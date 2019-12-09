From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiled Nix references build platform binaries
Date: Mon, 09 Dec 2019 02:09:50 +0000
Message-ID: <75324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75324
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building the cross-compiled version of Nix (I'm using an x86_64 system and want to use Nix in armv7l) with the following command succeeds:

`nix-build . -A pkgsCross.armv7l-hf-multiplatform.nixUnstable`

But it references the x86_64 versions of bash, coreutils and a few more derivations. This makes using Nix in my ARMv7l system fail because it will try to run x86_64 binaries.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-build . -A pkgsCross.armv7l-hf-multiplatform.nixUnstable` inside the nixpkgs directory (tested with `master` and `release-19.09` branches`)
2. Run `nix-store -q --references result | grep -E 'bash|coreutils'`. The printed outputs won't have `armv7l-unknown-linux-gnueabihf` in their name, indicating they are x86_64 derivations

**Expected behavior**
Rebuilding and running `nix-store -q --references result | grep -E 'bash|coreutils'` should print outputs with `armv7l-unknown-linux-gnueabihf` in their name.

**Workaround**

I was able to fix the bug with an ugly hack:

```diff
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 5c55ac31588..afcb5303da7 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -16,6 +16,7 @@ common =
   , storeDir
   , stateDir
   , confDir
+  , coreutils, bash, gzip, gnutar
   , withLibseccomp ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) libseccomp.meta.platforms, libseccomp
   , withAWS ? stdenv.isLinux || stdenv.isDarwin, aws-sdk-cpp
 
@@ -59,6 +60,18 @@ common =
       # Seems to be required when using std::atomic with 64-bit types
       NIX_LDFLAGS = lib.optionalString (stdenv.hostPlatform.system == "armv6l-linux") "-latomic";
 
+      preBuild = ''
+        coreutils="${coreutils}/bin" \
+          bash="${bash}/bin/bash" \
+          bzip2="${bzip2}/bin/bzip2" \
+          gzip="${gzip}/bin/gzip" \
+          xz="${xz}/bin/xz" \
+          tar="${gnutar}/bin/tar" \
+          tr="${coreutils}/bin/tr" \
+          substituteAllInPlace corepkgs/config.nix.in
+      '';
+
       preConfigure =
         # Copy libboost_context so we don't get all of Boost in our closure.
         # https://github.com/NixOS/nixpkgs/issues/45462
@@ -80,6 +93,7 @@ common =
           "--sysconfdir=${confDir}"
           "--disable-init-state"
           "--enable-gc"
+          "--with-coreutils-bin=${coreutils}/bin"
         ]
         ++ lib.optionals (!is20) [
           "--with-dbi=${perlPackages.DBI}/${perl.libPrefix}"
```

It built a working derivation of Nix, and I have been able to install and run Nix in my ARMv7l system (it is an Odroid HC2).

The `--with-coreutils-bin` option fixes the `result/etc/profile.d/nix.sh` file referencing an x86_64 version of coreutils. I haven't tested this change with other architectures, but this seems to be an acceptable change.

The `substituteAllInPlace` part is a horrible hack (that's why I didn't open a PR) that fixes the references to x86_64 derivations in the `result/share/nix/corepkgs/config.nix` file. There should be a better way to fix this, but I'm not sure how :(

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.1510.131ff6dd9c8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1510.131ff6dd9c8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
    - nix
    - nixUnstable
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75324
