From: "Shangshui0302" <Shangshui0302@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strata: init at 1.5.0
Date: Fri, 09 Oct 2026 05:00:30 +0000
Message-ID: <570118.c6074612234@nixpkgs.nixlore.dev>
In-Reply-To: <570118@nixpkgs.nixlore.dev>
References: <570118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118#issuecomment-6074612234
X-GitHub-Login: Shangshui0302
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009050030.ycp48cZxia1RWhN0x6SdaBjcgBMFgwrqBQ91leTwRrE@z>

> Thanks for packaging Strata! I maintain [a local overlay of the same version for my personal laptop](https://github.com/Th1nkK1D/nixos-config/blob/main/pkgs/strata/package.nix) and I plan to keep using it for a few weeks for Strata to stabilize and give the maintainer feedbacks before creating a PR. But since your go first I have some questions/suggestions, and a few things from it might fill some gaps here:
> 
> **1. libraw is missing from the sandbox tools**
> 
> The preview sandbox calls `simple_dcraw` (`src/sandbox_helper.rs:658`) and `raw-identify` (`src/sandbox_helper/raw_metadata.rs:16`), both from libraw. Neither is in `runtimeTools`, so I'd expect thumbnails, previews and metadata for camera RAW files (CR2/NEF/ARW…) to fail. Your validation list doesn't include RAW, so this may not have come up.
> 
> ```nix
>   runtimeTools = [
>     ...
>     libraw
>   ];
> ```
> 
> **2. Ship the D-Bus and portal files in the package**
> 
> Upstream ships the FileManager1 D-Bus service and the FileChooser portal backend in `data/`. Installing them into `$out` means NixOS users can use them through `xdg.portal.extraPortals = [ pkgs.strata ];` without running the in-app desktop setup, which writes into `~/.local/share` and is what `desktop.patch` is there to support:
> 
> ```nix
>     install -Dm644 data/io.github.lgse.Strata.FileManager1.service \
>       $out/share/dbus-1/services/io.github.lgse.Strata.FileManager1.service
>     substituteInPlace $out/share/dbus-1/services/io.github.lgse.Strata.FileManager1.service \
>       --replace-fail /usr/bin/strata $out/bin/strata
> 
>     install -Dm644 data/portal/strata.portal \
>       $out/share/xdg-desktop-portal/portals/strata.portal
>     install -Dm644 data/portal/org.freedesktop.impl.portal.desktop.strata.service.in \
>       $out/share/dbus-1/services/org.freedesktop.impl.portal.desktop.strata.service
>     substituteInPlace $out/share/dbus-1/services/org.freedesktop.impl.portal.desktop.strata.service \
>       --replace-fail @STRATA_EXECUTABLE@ $out/bin/strata
> ```
> 
> **3. (minor) xdg-terminal-exec**
> 
> "Open terminal here" tries `xdg-terminal-exec` first (`src/ui/terminal.rs`) and falls back to known terminals. Adding it to the wrapper PATH lets the action respect the user's preferred terminal from `xdg-terminals.list`:
> 
> ```nix
>       --prefix PATH : ${lib.makeBinPath [ xdg-terminal-exec ]}
> ```
> 
> **4. (question) Update script**
> 
> There's no `passthru.updateScript`, and since `STRATA_BUILD_COMMIT` is hard-coded, nix-update won't change it on bumps. Maybe add `passthru.updateScript = nix-update-script { };`, and either note that the commit hash needs a manual update or use `finalAttrs.src.tag` instead.
> 
> I assumed you might not want to enable an auto-update script because you apply many patches to the package, and those patches are fragile and may break with new versions. If you think these patches are crucial, I’d suggest opening an issue upstream to discuss them with the maintainer. They’re very responsive and helpful. I opened two issues there ([lgse/strata#1329](https://github.com/lgse/strata/issues/1329) and [lgse/strata#1327](https://github.com/lgse/strata/issues/1327)) to prepare for integrating it into Nixpkgs, and they were resolved within a few days.
> 
> Hope these help!

  

Thanks for the suggestions! Updated in [59c712f](https://github.com/Shangshui0302/nixpkgs/commit/59c712fd655e16c0dd1f1b4f0d4322c7aa2df1c4):

1. Added `libraw` to `runtimeTools` for the RAW helpers.

2. Installed the FileChooser portal definition and D-Bus service, pointing activation at the wrapped executable. FileManager1 is provided as an opt-in template under `share/strata`, following [upstream’s packaging guidance](https://github.com/lgse/strata/blob/v0.21.0/docs/packaging.md) to avoid competing providers for the same bus name.

3. Added `xdg-terminal-exec` to the application wrapper `PATH`, outside the preview sandbox helpers.

4. Added the standard `nix-update-script`. I had been cautious about updates because of the downstream patches. `STRATA_BUILD_COMMIT` still records the actual release SHA, with comments requiring manual synchronization and patch review when updating.

The existing six patches and full test configuration are retained, with installation checks added for the new resources. I’ll also consider opening upstream issues or submitting PRs for the changes that could be handled upstream, to reduce the downstream patch burden.

Thanks also for opening those upstream issues. I’ll incorporate the new upstream fixes into this package as soon as possible.
