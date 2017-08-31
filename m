From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Remove redundant hardening
Date: Thu, 31 Aug 2017 23:39:04 +0000
Message-ID: <28555.c326448418@nixpkgs.nixlore.dev>
In-Reply-To: <28555@nixpkgs.nixlore.dev>
References: <28555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28555#issuecomment-326448418
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change to `pkgs/stdenv/generic/make-derivation.nix` helps with debugging:
```
-    let allHardeningFlags = [
-      "fortify" "stackprotector" "pie" "pic" "strictoverflow" "format" "relro"
-      "bindnow"
-    ];
-    in assert lib.all
-      (flag: lib.elem flag allHardeningFlags)
-      (hardeningEnable ++ hardeningDisable);
-
-    let
+    let unsupportedHardeningFlags = lib.subtractLists [
+      "fortify" "stackprotector" "pie" "pic" "strictoverflow" "format" "relro" "bindnow"
+    ] (hardeningEnable ++ hardeningDisable);
+    in if builtins.length unsupportedHardeningFlags != 0
+    then abort ("unsupported hardening flags: " + lib.escapeShellArgs unsupportedHardeningFlags)
+    else let
```

`nix-build ~/.nixpkgs/nixpkgs -A gnat --show-trace` fails with intelligible
```
while evaluating ‘mkDerivation’ at /home/uj/.nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:15:5, called from /home/uj/.nixpkgs/nixpkgs/pkgs/development/compilers/gcc/4.5/default.nix:128:1:
evaluation aborted with the following error message: ‘unsupported hardening flags: 'all'’
```
but `nix-build ~/.nixpkgs/nixpkgs -A nixUnstable --show-trace` fails with mysterious
```
while evaluating ‘override’ at /home/uj/.nixpkgs/nixpkgs/lib/customisation.nix:78:20, called from /home/uj/.nixpkgs/nixpkgs/pkgs/tools/package-management/nix/default.nix:13:8:
while evaluating ‘makeOverridable’ at /home/uj/.nixpkgs/nixpkgs/lib/customisation.nix:72:24, called from /home/uj/.nixpkgs/nixpkgs/lib/customisation.nix:78:29:
while evaluating anonymous function at /home/uj/.nixpkgs/nixpkgs/pkgs/os-specific/linux/busybox/default.nix:1:1, called from /home/uj/.nixpkgs/nixpkgs/lib/customisation.nix:74:12:
while evaluating ‘mkDerivation’ at /home/uj/.nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:15:5, called from /home/uj/.nixpkgs/nixpkgs/pkgs/os-specific/linux/busybox/default.nix:29:1:
evaluation aborted with the following error message: ‘unsupported hardening flags: 'fortify'’
```
