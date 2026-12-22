From: "Sander Mirck" <sandermirck@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimmory: put kepubify and ffprobe on PATH
Date: Tue, 22 Dec 2026 19:48:05 +0000
Message-ID: <606093.patch.2d8c5170d880@nixpkgs.nixlore.dev>
In-Reply-To: <606093@nixpkgs.nixlore.dev>
References: <606093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606093/commits/2d8c5170d88045f418ab6dc8216d1603fa8af1f4
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `kepubify` and `ffprobe` are looked up on PATH by the app (KEPUB conversion, audiobook metadata)
- The wrapper only set LD_LIBRARY_PATH, and the module sets no unit path, so both were missing in the service
- Add them via `lib.makeBinPath` in the makeWrapper; add a regression subtest to nixosTests.grimmory
- Resolves #606042

Assisted-by: OpenCode Muse Ember 1.1
---
 nixos/tests/grimmory.nix             | 4 ++++
 pkgs/by-name/gr/grimmory/package.nix | 6 ++++++
 2 files changed, 10 insertions(+)

diff --git a/nixos/tests/grimmory.nix b/nixos/tests/grimmory.nix
index 9c7a11038f2c..d5bd7dc407bf 100644
--- a/nixos/tests/grimmory.nix
+++ b/nixos/tests/grimmory.nix
@@ -60,6 +60,10 @@
         with subtest("Check API accessible"):
           grimmory.succeed("curl --fail http://localhost:6060/api/v1/healthcheck")
 
+        with subtest("Check kepubify and ffprobe are on the service PATH"):
+          grimmory.succeed("for p in $(pgrep -u grimmory); do tr '\\0' '\\n' < /proc/$p/environ; done | grep -q kepubify")
+          grimmory.succeed("for p in $(pgrep -u grimmory); do tr '\\0' '\\n' < /proc/$p/environ; done | grep -q ffmpeg-headless")
+
         with subtest("Create an admin user"):
           grimmory.succeed('curl --fail -X POST -H "Content-Type: application/json" --data \'{"username":"admin","password":"snakeoil-password","name":"Admin","email":"admin@localhost"}\' http://localhost:6060/api/v1/setup')
 
diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
index 679e6506ade1..02c7e9cd185e 100644
--- a/pkgs/by-name/gr/grimmory/package.nix
+++ b/pkgs/by-name/gr/grimmory/package.nix
@@ -87,6 +87,12 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper ${lib.getExe temurin-jre-bin-25} $out/bin/grimmory \
       --set APP_VERSION ${finalAttrs.env.APP_VERSION} \
       --set APP_REVISION ${finalAttrs.env.APP_REVISION} \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          kepubify
+          ffmpeg-headless
+        ]
+      }" \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
       --add-flags "-Djava.library.path=${lib.makeLibraryPath finalAttrs.buildInputs}" \
       --add-flags "--enable-native-access=ALL-UNNAMED --enable-preview -XX:-UseBASE64Intrinsics -jar $out/share/grimmory/grimmory.jar"
