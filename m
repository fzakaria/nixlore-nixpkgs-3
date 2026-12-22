From: "Sander Mirck" <sandermirck@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimmory: put kepubify and ffprobe on PATH
Date: Tue, 22 Dec 2026 19:48:05 +0000
Message-ID: <606093.patch.f8a0e7a505f4@nixpkgs.nixlore.dev>
In-Reply-To: <606093@nixpkgs.nixlore.dev>
References: <606093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606093/commits/f8a0e7a505f45f26e9219083aeb454f08b3c65b1
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `kepubify` and `ffprobe` are looked up on PATH by the app (KEPUB conversion, audiobook metadata)
- Add `kepubify` and `ffmpeg-headless` to `systemd.services.grimmory.path` in the NixOS module
- Remove them from `buildInputs` and the wrapper, since they are runtime-only tools
- Add a regression subtest to nixosTests.grimmory

Resolves #606042

Assisted-by: OpenCode Muse Ember 1.1
Assisted-by: OpenCode DeepSeek V4.1 Flash
---
 nixos/modules/services/web-apps/grimmory.nix | 6 ++++++
 nixos/tests/grimmory.nix                     | 4 ++++
 pkgs/by-name/gr/grimmory/package.nix         | 4 ----
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
index 63e4ec11cf2c..a06cdbff886e 100644
--- a/nixos/modules/services/web-apps/grimmory.nix
+++ b/nixos/modules/services/web-apps/grimmory.nix
@@ -225,6 +225,12 @@ in
 
       environment = cfg.environment;
 
+      # Grimmory looks up `kepubify` (KEPUB conversion) and `ffprobe` (via ffmpeg-headless) on PATH.
+      path = [
+        pkgs.kepubify
+        pkgs.ffmpeg-headless
+      ];
+
       script =
         if cfg.database.passwordFile != null then
           ''
diff --git a/nixos/tests/grimmory.nix b/nixos/tests/grimmory.nix
index 9c7a11038f2c..878056ea264c 100644
--- a/nixos/tests/grimmory.nix
+++ b/nixos/tests/grimmory.nix
@@ -60,6 +60,10 @@
         with subtest("Check API accessible"):
           grimmory.succeed("curl --fail http://localhost:6060/api/v1/healthcheck")
 
+        with subtest("Check kepubify and ffprobe are on the service PATH"):
+          grimmory.succeed("systemctl cat grimmory.service | grep -q kepubify")
+          grimmory.succeed("systemctl cat grimmory.service | grep -q ffmpeg-headless")
+
         with subtest("Create an admin user"):
           grimmory.succeed('curl --fail -X POST -H "Content-Type: application/json" --data \'{"username":"admin","password":"snakeoil-password","name":"Admin","email":"admin@localhost"}\' http://localhost:6060/api/v1/setup')
 
diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
index 679e6506ade1..405cbc28e103 100644
--- a/pkgs/by-name/gr/grimmory/package.nix
+++ b/pkgs/by-name/gr/grimmory/package.nix
@@ -12,8 +12,6 @@
   jdk25_headless,
   libarchive,
   libepubgen,
-  ffmpeg-headless,
-  kepubify,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "grimmory";
@@ -41,8 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    ffmpeg-headless
-    kepubify
     libarchive
     libepubgen
   ];
