From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 04:32:29 +0000
Message-ID: <487497.rc2772229907@nixpkgs.nixlore.dev>
In-Reply-To: <487497.rc2772021486@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.rc2772021486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r2772229907
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206043229.B3kyXMwYrxSeGxyttmyKdqdJSIjacRagw5nyfYYQ-og@z>

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
> @@ -90,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  postFixup = lib.optionals withLuks2ExternalTokens ''
> +    patchelf --add-rpath "${systemd}/lib/cryptsetup" $out/lib/libcryptsetup.so

This just needed an ignore on a `$(MKDIR_P)` that's inaccessible in the sandbox:

```diff
diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index d310ed986ca9..f0627297af19 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchurl,
+  automake,
+  autoconf,
   lvm2,
   json_c,
   asciidoctor,
@@ -12,6 +14,7 @@
   nixosTests,
   libargon2,
   withInternalArgon2 ? false,
+  withLuks2ExternalTokens ? !stdenv.hostPlatform.isStatic,
 
   # Programs enabled by default upstream are implicitly enabled unless
   # manually set to false.
@@ -42,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SoojuLnRoyUEUuQKzq1EIaA+RaOJVK0FlWNPQmaqgA8=";
   };
 
+  # This path is where cryptsetup tokens are accessible in the current system.
+  # Doing it with a distinct systemd compile causes either the closure to expand in size
+  # or circular dependencies.
+  runPath = "/run/current-system/sw/lib/cryptsetup";
+
   patches = [
     # Allow reading tokens from a relative path, see #167994
     ./relative-token-path.patch
@@ -53,7 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
     # O_DIRECT is filesystem dependent and fails in a sandbox (on tmpfs)
     # and on several filesystem types (btrfs, zfs) without sandboxing.
     # Remove it, see discussion in #46151
-    substituteInPlace tests/unit-utils-io.c --replace "| O_DIRECT" ""
+    substituteInPlace tests/unit-utils-io.c --replace-fail "| O_DIRECT" ""
+
+    # Avoid erroring when trying to install in EXTERNAL_LUKS2_TOKENS_PATH,
+    # which doesn't exist in the sandbox
+    substituteInPlace Makefile.am --replace-fail '$(MKDIR_P)' '-$(MKDIR_P)'
   '';
 
   NIX_LDFLAGS = lib.optionalString (stdenv.cc.isGNU && !stdenv.hostPlatform.isStatic) "-lgcc_s";
@@ -69,7 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!withInternalArgon2) [
     "--enable-libargon2"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isStatic [
+  ++ lib.optionals withLuks2ExternalTokens [
+    "--with-luks2-external-tokens-path=${finalAttrs.runPath}"
+  ]
+  ++ lib.optionals (!withLuks2ExternalTokens) [
     "--disable-external-tokens"
     # We have to override this even though we're removing token
     # support, because the path still gets included in the binary even
@@ -78,7 +93,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ (lib.mapAttrsToList (lib.flip lib.enableFeature)) programs;
 
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals rebuildMan [ asciidoctor ];
+  nativeBuildInputs = [
+    automake
+    autoconf
+    pkg-config
+  ]
+  ++ lib.optionals rebuildMan [ asciidoctor ];
   propagatedBuildInputs = [
     lvm2
     json_c
@@ -90,6 +110,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # We need to make sure this is in RUNPATH so cryptsetup can
+  # can dlopen() the token libraries
+  postFixup = lib.optionalString withLuks2ExternalTokens ''
+    patchelf --add-rpath $runPath $out/lib/libcryptsetup.so
+  '';
+
   # The test [7] header backup in compat-test fails with a mysterious
   # "out of memory" error, even though tons of memory is available.
   # Issue filed upstream: https://gitlab.com/cryptsetup/cryptsetup/-/issues/763
```

```
$ nix-build -A cryptsetup.all
$ readelf -a result/lib/libcryptsetup.so | grep RUNPATH
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/8fwg7nzmn4jvyw1r7y1653aiz1gz5d4z-util-linux-minimal-2.41.3-lib/lib:/nix/store/lpkviwdhal4xszrzqpm0g5qkgwa9ai3z-lvm2-2.03.38-lib/lib:/nix/store/g7lir5wb7g1a31szgw6n5wa0kbsq04zd-openssl-3.6.0/lib:/nix/store/kn9jqbdnq8ngp0375r7nvlvn40gxlqfd-json-c-0.18/lib:/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib:/nix/store/j2kgllgds4w7na8zqv1msi0mpvpjxda8-gcc-15.2.0-lib/lib:/run/current-system/sw/lib/cryptsetup]


```
