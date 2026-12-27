From: "prince-g12" <prince-g12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Closure bloat bug in rebuildImage: result keeps a reference to kernel.dev
Date: Sun, 27 Dec 2026 14:00:29 +0000
Message-ID: <608063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608063
X-GitHub-Login: prince-g12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

I'm using `linuxPackages.rebuildImage` to embed module signing certificates, so signed modules load with Secure Boot and lockdown on. On some kernel configs, for example with UBSAN enabled, the rebuilt image keeps a reference to `kernel.dev`. That pulls the whole kernel build tree and toolchain into the system closure. This affects anyone using `rebuildImage` on such a kernel.

`nix-store -q --references` on the rebuilt image lists only `kernel.dev`. And `nix why-depends` shows the system pulling in gcc, binutils, python and rust sources through it. About 1.5 GiB extra.

Seen on NVIDIA's DGX Spark kernel, aarch64, via graham33/nixos-dgx-spark, nixpkgs `d67c86a8`. With UBSAN, the arm64 `Image` holds about 2600 absolute paths into `kernel.dev`. That kernel's own build scrubs them, but the `rebuildImage` result doesn't.

Not checked: whether nixpkgs' own kernels, without UBSAN, have the same problem.

### Steps to reproduce

On an aarch64-linux machine with flakes enabled:

1. Rebuild the image of the DGX Spark kernel. No certificates are needed for this.

   ```sh
   nix build --out-link rebuilt-image --expr '
     (builtins.getFlake "github:graham33/nixos-dgx-spark/524d240f9c3383230f868e00e2007bfcd7729dc4")
       .nixosConfigurations.dgx-spark.config.boot.kernelPackages.rebuildImage { target = "Image"; }'
   ```

2. List what the result refers to:

   ```sh
   nix-store -q --references ./rebuilt-image
   ```

3. Check the size of everything it pulls in:

   ```sh
   nix path-info -Sh ./rebuilt-image
   ```

**With this bug:** step 2 shows a path ending in `linux-7.0.14-nvidia-dev`. That is `kernel.dev`, the kernel's build files. Step 3 shows about 1.5 GiB.

### Minimal reproducer

```nix

```

### Expected behaviour

**Without this bug:** step 2 shows nothing, and step 3 shows only the size of the image itself.


### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

**Suggested fix**

Scrub `kernel.dev` from the rebuilt image with `remove-references-to`, and add `disallowedReferences` so it can't sneak back in. This is safe, because the scrub only swaps the store hash for a same-length dummy, and those paths are just UBSAN source labels. The guard turns any future leak into a build failure instead of silent bloat.

I run this same scrub and check in my own config on two DGX Sparks. Both boot with Secure Boot and lockdown on, and every module verifies. The diff itself hasn't been built yet.

Diff below.

```diff
diff --git a/pkgs/os-specific/linux/kernel/rebuild-image.nix b/pkgs/os-specific/linux/kernel/rebuild-image.nix
index e5e867e..f126c0a 100644
--- a/pkgs/os-specific/linux/kernel/rebuild-image.nix
+++ b/pkgs/os-specific/linux/kernel/rebuild-image.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildPackages,
   kernel,
 }:
 
@@ -59,6 +60,13 @@ stdenv.mkDerivation {
     fi
   '';
 
+  postFixup = ''
+    find "$out" -type f -print0 \
+      | xargs -0 -r ${buildPackages.removeReferencesTo}/bin/remove-references-to -t ${kernel.dev}
+  '';
+
+  disallowedReferences = [ kernel.dev ];
+
   env = kernel.env // {
     buildRoot = ".";
   };
```

**Related**

- graham33/nixos-dgx-spark issue 189, where I posted the full Secure Boot setup: https://github.com/graham33/nixos-dgx-spark/issues/189#issuecomment-8120701415
- https://github.com/NixOS/nixpkgs/issues/605100

Disclosure: Claude assisted with this.

### System metadata

system: "aarch64-linux"
host os: Linux 7.0.14, NixOS, 27.05 (Axolotl), 27.05.20261213.d67c86a
multi-user?: yes
sandbox: yes
version: nix-env (Nix) 2.35.6
nixpkgs: /nix/store/7755ywjy8a4a0q9kd71hlqvfkgvw3nn3-source

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608063
