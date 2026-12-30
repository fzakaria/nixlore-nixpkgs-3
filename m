From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel: 20261022 -> 20261222
Date: Wed, 30 Dec 2026 18:47:09 +0000
Message-ID: <609532.patch.6309f0fae68b@nixpkgs.nixlore.dev>
In-Reply-To: <609532@nixpkgs.nixlore.dev>
References: <609532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609532/commits/6309f0fae68bbfc18aebd6b80ae7aabbe356997a
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230184709.RF8J33In79vdPOgo5jEW7HVoQqLjMo13h7stnQt6IWE@z>

---
 pkgs/by-name/pa/parallel/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pa/parallel/package.nix b/pkgs/by-name/pa/parallel/package.nix
index 168c4927147a..a2c4396cbc15 100644
--- a/pkgs/by-name/pa/parallel/package.nix
+++ b/pkgs/by-name/pa/parallel/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parallel";
-  version = "20261022";
+  version = "20261222";
 
   src = fetchurl {
     url = "mirror://gnu/parallel/parallel-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-T7DS1NFKTvZEjHiMsrz96fvgC41L3GN6fkwI+MVFOlU=";
+    hash = "sha256-Ev/yTx540NfIrmiJeQUWIiYJhyPA5eWPqsvsBg6oTX8=";
   };
 
   outputs = [
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     substituteInPlace Makefile.in \
-      --replace '$(DESTDIR)$(bindir)/parallel --shell-completion' '${lib.getExe buildPackages.parallel} --shell-completion'
+      --replace-fail '$(DESTDIR)$(bindir)/parallel --shell-completion' '${lib.getExe buildPackages.parallel} --shell-completion'
   '';
 
   preInstall = ''
@@ -56,14 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
       }"
   '';
 
-  # Force run `check` instead of the `tests` target, because the `test` target depends on a private testsuite.
-  # The reason `check` isn't used by default is due to it failing when selecting the target to run. (due to stdenv not overriding the Makefiles SHELL variable from `/bin/bash`).
-  #
-  # See:
-  #   https://github.com/NixOS/nixpkgs/blob/ef4f672aa2be8b268a4280e8e2a68cd97a4cf67b/pkgs/stdenv/generic/setup.sh#L1541
-  #   https://github.com/NixOS/nixpkgs/blob/ef4f672aa2be8b268a4280e8e2a68cd97a4cf67b/pkgs/stdenv/generic/setup.sh#L1555
-  checkTarget = "check";
-  doCheck = true;
+  # There aren't any checks shipped.
+  doCheck = false;
 
   meta = {
     description = "Shell tool for executing jobs in parallel";
