From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabnzbd: fix GHSA-xjqv-pjjv-q6xg
Date: Wed, 23 Dec 2026 19:35:44 +0000
Message-ID: <606592.patch.b561df24835c@nixpkgs.nixlore.dev>
In-Reply-To: <606592@nixpkgs.nixlore.dev>
References: <606592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606592/commits/b561df24835c0cb1838e39746fb88f870c4426b1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabnzbd/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index f79ced345995..8ef5b86501da 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   coreutils,
   fetchFromGitHub,
+  fetchpatch,
   fetchPypi,
   python3,
   unzip,
@@ -72,6 +73,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-sxVKMXoNXziylItl9kJ5aTveZbe6LjFs/62Y4N1ZEtY=";
   };
 
+  patches = [
+    # https://github.com/sabnzbd/sabnzbd/security/advisories/GHSA-xjqv-pjjv-q6xg
+    (fetchpatch {
+      url = "https://github.com/sabnzbd/sabnzbd/commit/d3c7434aebb7585b5639d5573326b4da4e8bc93a.patch";
+      hash = "sha256-DGIOVbvfSq6AlHnFcC9Jb4NA+nAQ/BuOLGPEtZCzPWI=";
+    })
+  ];
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ pythonEnv ];
 
