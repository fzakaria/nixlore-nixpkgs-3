From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] agorakit: 1.11 -> 1.11.4
Date: Mon, 28 Dec 2026 06:44:46 +0000
Message-ID: <589465.c8141884503@nixpkgs.nixlore.dev>
In-Reply-To: <589465@nixpkgs.nixlore.dev>
References: <589465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589465#issuecomment-8141884503
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `npb` result for [#589465](https://github.com/NixOS/nixpkgs/pull/589465)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/51851209277/attempts/2

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 505a3d0ea1cff0c36bfe65abd7497257969d9071 → 505a3d0ea1cff0c36bfe65abd7497257969d9071\* (`aarch64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux --base 505a3d0ea1cff0c36bfe65abd7497257969d9071 --head 505a3d0ea1cff0c36bfe65abd7497257969d9071 --patch /dev/stdin <<'PATCH'
diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index 84bda144718fc42ffca65f5bb2db0ad34ed5dbf3..96401120b4a760d8a47ca8cd43d92ea5c89769c7 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -35,7 +35,7 @@ in
   options.services.agorakit = {
     enable = mkEnableOption "agorakit";
 
-    phpPackage = mkPackageOption pkgs "php82" { };
+    phpPackage = mkPackageOption pkgs "php" { };
 
     user = mkOption {
       default = "agorakit";
diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index 6cb3ee05791bdf9bba4a5fcfb9ac51ae8fb54579..e0ed13ffb0777a2c4051185f37ae79a1ca001904 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -1,20 +1,21 @@
 {
   lib,
   fetchFromGitHub,
-  php82,
+  php,
   nix-update-script,
   dataDir ? "/var/lib/agorakit",
+  nixosTests,
 }:
 
-php82.buildComposerProject2 (finalAttrs: {
+php.buildComposerProject2 (finalAttrs: {
   pname = "agorakit";
-  version = "1.11";
+  version = "1.11.4";
 
   src = fetchFromGitHub {
     owner = "agorakit";
     repo = "agorakit";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-YCHszRi+atEkaM9bHncpRtQsuiS6P22yKSqYzXq8flk=";
+    sha256 = "sha256-1OLH65Hp9bmhqPFjU8K5xmMyWzqScjJDcuqpfZHQoSw=";
   };
 
   installPhase = ''
@@ -27,14 +28,21 @@ php82.buildComposerProject2 (finalAttrs: {
     runHook postInstall
   '';
 
-  vendorHash = "sha256-3Kxuvmb3eZN3ChW59b5rITgCe4NqPHIBHau1PBmxPis=";
+  vendorHash = "sha256-iwVmxsadA/HrNbJcsB1q21BINSSwPrBiwE3ztw/smvo=";
   composerStrictValidation = false;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = { inherit (nixosTests) agorakit; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Web-based, open-source groupware";
-    longDescription = "AgoraKit is web-based, open-source groupware for citizens' initiatives. By creating collaborative groups, people can discuss topics, organize events, store files and keep everyone updated as needed. AgoraKit is a forum, calendar, file manager and email notifier.";
+    longDescription = ''
+      AgoraKit is web-based, open-source groupware for citizens' initiatives.
+      By creating collaborative groups, people can discuss topics, organize events, store files and keep everyone updated as needed.
+      AgoraKit is a forum, calendar, file manager and email notifier.
+    '';
     homepage = "https://github.com/agorakit/agorakit";
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.all;
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

➖ → ❌ · 1 package
- `agorakit.tests.agorakit`

❌ → ❌ · 3 packages
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrub`
- `nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot`

✅ → ✅ · 4 packages
- `agorakit`
- `nixos-install-tools.tests.nixos-install-help`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

---
