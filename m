From: "hhm" <heehooman+vcs-ci@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clementine: add patch to fix building with newer chromaprint
Date: Wed, 24 Apr 2019 02:15:11 +0000
Message-ID: <60137.patch.ab5444556148@nixpkgs.nixlore.dev>
In-Reply-To: <60137@nixpkgs.nixlore.dev>
References: <60137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60137/commits/ab5444556148e2f64bf2cd134d40bee004b917fa
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/clementine/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index 1b0dfebe22c2..7d7ce34ddc20 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -28,6 +28,11 @@ let
       url = "https://github.com/clementine-player/Clementine/pull/5630.patch";
       sha256 = "0px7xp1m4nvrncx8sga1qlxppk562wrk2qqk19iiry84nxg20mk4";
     })
+    (fetchpatch {
+      # Fixes compilation with newer chromaprint
+      url = "https://github.com/clementine-player/Clementine/pull/5553.patch";
+      sha256 = "1c27akly256zwcsp8qipwnlc15j2llly3x5cqsasbx4xb7gwkjac";
+    })
   ];
 
   nativeBuildInputs = [ cmake pkgconfig ];
