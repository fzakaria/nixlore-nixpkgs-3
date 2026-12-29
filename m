From: "vitalikr2x3" <vitalikr2x3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lyrics-term: enable strictDeps and structuredAttrs
Date: Tue, 29 Dec 2026 11:27:03 +0000
Message-ID: <608886.patch.01eb9114db30@nixpkgs.nixlore.dev>
In-Reply-To: <608886@nixpkgs.nixlore.dev>
References: <608886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608886/commits/01eb9114db30f93bd6501e8508f2c8862d71bb38
X-GitHub-Login: vitalikr2x3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lyrics-term/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ly/lyrics-term/package.nix b/pkgs/by-name/ly/lyrics-term/package.nix
index 446b28ea43c0..62e87d03322b 100644
--- a/pkgs/by-name/ly/lyrics-term/package.nix
+++ b/pkgs/by-name/ly/lyrics-term/package.nix
@@ -21,6 +21,8 @@ let
   };
 in
 stdenv.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
   pname = "lyrics-term";
   version = "4.0.0";
 
