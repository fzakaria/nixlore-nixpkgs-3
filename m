From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.moviepy: disable test that fails under ffmpeg 9
Date: Sun, 27 Dec 2026 17:20:57 +0000
Message-ID: <608135.patch.80e085f32acb@nixpkgs.nixlore.dev>
In-Reply-To: <608135@nixpkgs.nixlore.dev>
References: <608135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608135/commits/80e085f32acb5872dc7c700f952811d592c3d1e2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Zulko/moviepy/issues/2646
---
 pkgs/development/python-modules/moviepy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/moviepy/default.nix b/pkgs/development/python-modules/moviepy/default.nix
index 419cec28e2e5..336cbcb46f31 100644
--- a/pkgs/development/python-modules/moviepy/default.nix
+++ b/pkgs/development/python-modules/moviepy/default.nix
@@ -72,6 +72,8 @@ buildPythonPackage rec {
     # Failed: DID NOT RAISE <class 'OSError'>
     "test_ffmpeg_resize"
     "test_ffmpeg_stabilize_video"
+    # https://github.com/Zulko/moviepy/issues/2646
+    "test_read_transparent_video"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Failed: Timeout >30.0s
