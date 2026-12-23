From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] airplay-cli: 0.5.19 -> 0.5.29
Date: Wed, 23 Dec 2026 16:08:12 +0000
Message-ID: <606534.patch.a7b9570ff6b8@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/a7b9570ff6b879437e8b86f94a84f459a49a11d1
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223160812.vX1vUgtHBmGbIhmtHI0YI5PHgVd5s3T2Reu_VOh5pi8@z>

---
 pkgs/by-name/ai/airplay-cli/package.nix       |  4 ++--
 .../mu/music-assistant/shairport-sync.patch   | 20 -------------------
 2 files changed, 2 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/mu/music-assistant/shairport-sync.patch

diff --git a/pkgs/by-name/ai/airplay-cli/package.nix b/pkgs/by-name/ai/airplay-cli/package.nix
index 00f24f578e26..42e5f0b265af 100644
--- a/pkgs/by-name/ai/airplay-cli/package.nix
+++ b/pkgs/by-name/ai/airplay-cli/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "airplay-cli";
   # nixpkgs-update: no auto update
   # updated together with music-assistant
-  version = "0.5.19";
+  version = "0.5.29";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/music-assistant/server/blob/stable/Dockerfile#L7
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-hksEH/VRHNColJYqpXHZ3BVHSGUU8fsYtM3zVQAi7PY=";
+    hash = "sha256-wbJordW5xkJK7LiBDTuYM/AmL+0+VISJuAlJEa+sRDw=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/mu/music-assistant/shairport-sync.patch b/pkgs/by-name/mu/music-assistant/shairport-sync.patch
deleted file mode 100644
index cb9db0365a6a..000000000000
--- a/pkgs/by-name/mu/music-assistant/shairport-sync.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/music_assistant/providers/airplay_receiver/helpers.py b/music_assistant/providers/airplay_receiver/helpers.py
-index 6f2b35df7..d80dd1128 100644
---- a/music_assistant/providers/airplay_receiver/helpers.py
-+++ b/music_assistant/providers/airplay_receiver/helpers.py
-@@ -22,15 +22,9 @@ async def check_shairport_sync(shairport_path: str) -> str | None:
-         except OSError:
-             return None
- 
--    # First, check if bundled binary exists
--    base_path = os.path.join(os.path.dirname(__file__), "bin")
-     system = platform.system().lower().replace("darwin", "macos")
-     architecture = platform.machine().lower()
- 
--    if shairport_binary := await check_shairport_sync(
--        os.path.join(base_path, f"shairport-sync-{system}-{architecture}")
--    ):
--        return shairport_binary
- 
-     # If no bundled binary, check system PATH
-     if system_binary := shutil.which("shairport-sync"):
