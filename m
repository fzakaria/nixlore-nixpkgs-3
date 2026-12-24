From: "bernborgess" <bernborgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `appimage-run` recursively invokes itself with DwarFS AppImages, exhausting user namespaces
Date: Thu, 24 Dec 2026 17:17:16 +0000
Message-ID: <606979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606979
X-GitHub-Login: bernborgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224171716.yEcENYGjY1d04S_FH8pAizcxBw3RuK9oAlGuSqIDWg8@z>

### Summary

Running a DwarFS-based AppImage through NixOS's `appimage-run` can trigger recursive invocation of the AppImage handler.

The resulting process chain repeatedly creates Bubblewrap sandboxes until namespace creation fails with `ENOSPC`.

This was investigated using [WiiUDownloader v3.4](https://github.com/Xpl0itU/WiiUDownloader/releases/tag/v3.4), specifically its Linux x86_64 AppImage.

The application launches successfully when its DwarFS payload is extracted separately and its bundled Sharun runtime is used directly. This suggests that the application itself and its embedded runtime are functional.

> **Related known limitation:** The [Anylinux-AppImages FAQ](https://pkgforge-dev.github.io/Anylinux-AppImages/FAQ.html) already documents that NixOS appimage-run extracts the SquashFS metadata sidecar instead of the actual DwarFS payload. This report is not intended to duplicate that known format limitation. It documents an additional failure mode observed on NixOS: executing the placeholder AppRun re-enters the registered binfmt handler, causing recursive appimage-run and Bubblewrap invocations until namespace creation fails with ENOSPC.

### References

- [WiiUDownloader v3.4 release](https://github.com/Xpl0itU/WiiUDownloader/releases/tag/v3.4) — affected AppImage.
- [NixOS `appimage-run` implementation](https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/package-management/appimage-run) — package under investigation.
- [NixOS AppImage documentation](https://wiki.nixos.org/wiki/AppImage) — explains the AppImage binfmt registration.
- [Anylinux-AppImages FAQ](https://github.com/pkgforge-dev/Anylinux-AppImages/blob/main/FAQ.md) — documents the DwarFS versus SquashFS incompatibility with NixOS `appimage-run`.
- [Anylinux-AppImages project](https://github.com/pkgforge-dev/Anylinux-AppImages) — background on the DwarFS and Sharun packaging approach.
- [Sharun project](https://github.com/pkgforge-dev/Anylinux-sharun) — bundled application launcher.

### Environment

- NixOS unstable
- Architecture: x86_64
- Kernel: `6.18.67`
- Bubblewrap: `0.13.1`
- AppImage runtime: uruntime `0.8.5`
- AppImage: `WiiUDownloader-Linux-x86_64.AppImage`
- NixOS AppImage handler: `/run/binfmt/appimage_type_2`
- Handler target: `/nix/store/022ks2aj02hvbmbpvsmdrz42cfzikziw-appimage-run-0/bin/appimage-run`

### Steps to reproduce

1. Enable the NixOS AppImage binfmt handler. See the [NixOS AppImage documentation](https://wiki.nixos.org/wiki/AppImage).
2. Download the Linux x86_64 AppImage from [WiiUDownloader v3.4](https://github.com/Xpl0itU/WiiUDownloader/releases/tag/v3.4).
3. Run it explicitly through `appimage-run`:

   ```bash
   nix run nixpkgs#appimage-run -- ./WiiUDownloader-Linux-x86_64.AppImage
   ```

4. Alternatively, invoke the AppImage directly, allowing the registered binfmt handler to handle it:

   ```bash
   chmod +x ./WiiUDownloader-Linux-x86_64.AppImage
   ./WiiUDownloader-Linux-x86_64.AppImage
   ```

5. Observe the failure:

   ```text
   bwrap: Creating new namespace failed:
   nesting depth or /proc/sys/user/max_*_namespaces exceeded (ENOSPC)
   ```

### Additional diagnostic commands

Inspect the AppImage:

```bash
file WiiUDownloader-Linux-x86_64.AppImage

nix shell nixpkgs#binutils -c strings \
  WiiUDownloader-Linux-x86_64.AppImage |
  grep -iE 'DwarFS|uruntime|Universal RunImage'
```

Inspect the registered handler:

```bash
cat /proc/sys/fs/binfmt_misc/status

cat /proc/sys/fs/binfmt_misc/appimage_type_2
```

Inspect the extracted metadata-sidecar `AppRun`:

```bash
cat ~/.cache/appimage-run/*/AppRun
```

The affected AppImage's extracted `AppRun` contains:

```sh
#!/bin/sh
if [ -x "$APPIMAGE" ]; then
    exec "$APPIMAGE" "$@"
fi
echo 'This is not the real AppImage payload, this is a DwarFS AppImage, please use dwarfs to mount it instead'
exit 1
```

### Investigation and observed behavior

The investigation found the following:

1. The AppImage identifies itself as a DwarFS-based image and embeds uruntime 0.8.5.
2. NixOS's `appimage-run` extracts the SquashFS metadata image, which contains a placeholder `AppRun`, rather than extracting the actual DwarFS application payload.
3. The placeholder re-executes the original AppImage through `$APPIMAGE`.
4. The execution is caught again by NixOS's `binfmt_misc` registration, which invokes `appimage-run` again.
5. This repeats, creating nested Bubblewrap sandboxes until the kernel refuses further namespace creation.

This is consistent with the [Anylinux-AppImages FAQ](https://github.com/pkgforge-dev/Anylinux-AppImages/blob/main/FAQ.md), which explicitly documents that NixOS `appimage-run` extracts the SquashFS sidecar and runs its stub `AppRun` instead of handling the actual DwarFS payload.

We used `strace` to inspect the process tree. The trace showed repeated executions involving:

```text
container-init
/init
/usr/bin/appimage-exec.sh
~/.cache/appimage-run/.../AppRun
WiiUDownloader-Linux-x86_64.AppImage
bwrap
```

The trace contained 34 Bubblewrap executions in the recursive chain. The final namespace creation attempt failed with:

```text
clone(... CLONE_NEWNS|CLONE_NEWUSER|SIGCHLD) = -1 ENOSPC
```

This is why the initial namespace error appears to be misleading: ordinary user namespaces and standalone Bubblewrap work correctly on the affected system. The evidence points to recursive handler invocation, rather than an exhausted namespace limit caused by normal system activity.

### Workaround verified

We extracted the actual DwarFS payload using `dwarfsextract`:

```bash
nix shell nixpkgs#dwarfs -c dwarfsextract \
  -i ./WiiUDownloader-Linux-x86_64.AppImage \
  -o /tmp/wiiu-dwarfs \
  --skip-devices \
  --skip-specials
```

The extracted payload includes:

- `sharun`
- `AppRun.sh`
- `AppRun.lib`
- `bin/wiiudownloader`
- `shared/bin/wiiudownloader`
- `.env`
- `lib/lib.path`

The original `AppRun` is a placeholder, so we preserved it and replaced the entry point with a hardlink to the bundled Sharun executable:

```bash
mv /tmp/wiiu-dwarfs/AppRun \
   /tmp/wiiu-dwarfs/AppRun.dwarfs-placeholder

ln /tmp/wiiu-dwarfs/sharun \
   /tmp/wiiu-dwarfs/AppRun
```

Then launched the application:

```bash
SHARUN_WORKING_DIR=/tmp/wiiu-dwarfs \
APPIMAGE="$HOME/Games/WiiU/WiiUDownloader-Linux-x86_64.AppImage" \
/tmp/wiiu-dwarfs/AppRun
```

**Result:** WiiUDownloader's GUI appeared and the application remained running. It initialized its configuration normally.

This workaround does not invoke the NixOS AppImage binfmt handler recursively.

### Expected behavior

Ideally, `appimage-run` should either:

- Support this DwarFS-based AppImage format correctly; or
- Detect that the extracted `AppRun` is a DwarFS placeholder and terminate with a clear, actionable unsupported-format message.

At minimum, it should avoid recursively invoking itself through binfmt until namespace creation fails.

### Questions for maintainers

1. Is DwarFS-based AppImage support an intended capability of `appimage-run`?
2. Should the package detect this placeholder `AppRun` and handle the format differently?
3. Would it be appropriate to prevent recursive invocation of the registered binfmt handler?
4. If DwarFS is intentionally unsupported, could `appimage-run` detect this case and provide a useful error rather than entering a recursive sandbox loop?

### Additional affected applications tested

To determine whether this behavior was specific to WiiUDownloader, I tested other independently distributed AppImages using the same or related packaging ecosystem.

**1. [WiiUDownloader v3.4](https://github.com/Xpl0itU/WiiUDownloader/releases/tag/v3.4)**
- AppImage: `WiiUDownloader-Linux-x86_64.AppImage`
- Result: SquashFS metadata extraction succeeds, but executing the extracted `AppRun` re-executes the original AppImage. This causes recursive invocation through NixOS's binfmt handler, eventually exhausting nested namespace creation and failing with `ENOSPC`.
- This is the application used for the original investigation.

**2. [OpenTubeX v0.39.1-beta](https://github.com/OpenTubeX/OpenTubeX/releases)**
- AppImage: `opentubex-0.39.1-beta-amd64.appimage`
- Result: SquashFS metadata extraction succeeds, but executing the extracted `AppRun` prints:

  ```text
  This is not the real AppImage payload, this is a DwarFS AppImage, please use dwarfs to mount it instead
  ```

**3. [AM-GUI v1.0.3](https://github.com/Shikakiben/AM-GUI/releases)**
- AppImage: `AM-GUI-1.0.3-anylinux-x86_64.appimage`
- Result: Same behavior and error message as OpenTubeX.

Both applications therefore exhibit the same DwarFS placeholder behavior observed with WiiUDownloader.

**4. [GPU-T v0.2.2](https://github.com/lseurttyuu/GPU-T/releases)**
- AppImage: `GPU-T-0.2.2-x86_64.appimage`
- Result: `appimage-run` fails during extraction with:

  ```text
  FATAL ERROR: Can't find a valid SQUASHFS superblock
  ```

  This appears to be a separate incompatibility. I have not established whether GPU-T uses the same DwarFS metadata-sidecar layout.

These tests demonstrate that the WiiUDownloader issue is not isolated to a single application. At least two other unrelated AppImages exhibit the same placeholder execution failure, while another application fails even earlier during extraction.

I have not yet traced the execution of OpenTubeX or AM-GUI to establish whether they also trigger the recursive binfmt/Bubblewrap behavior observed with WiiUDownloader.

### Disclosure

This investigation and issue description were developed with assistance from ChatGPT.

ChatGPT helped formulate the hypothesis, interpret the execution traces, identify the likely interaction between the NixOS AppImage handler and the DwarFS runtime, and organize the findings into a reproducible bug report.

The commands were executed on the affected machine, and the observations and outputs described here were collected from those tests. The explanation of the underlying cause is an evidence-based hypothesis, not a claim that the maintainers have confirmed a bug.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606979
