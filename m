From: "Philipp Volguine" <phil.volguine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use fetchFromGitHub and add sha256
Date: Sun, 24 Jun 2018 23:40:42 +0000
Message-ID: <42544.patch.cb6506bc805d@nixpkgs.nixlore.dev>
In-Reply-To: <42544@nixpkgs.nixlore.dev>
References: <42544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42544/commits/cb6506bc805d7c919ab25194ba0a10165c52e091
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/muse/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/muse/default.nix b/pkgs/applications/audio/muse/default.nix
index e3426b189926..9687ff3106bd 100644
--- a/pkgs/applications/audio/muse/default.nix
+++ b/pkgs/applications/audio/muse/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, fetchFromGitHub
 , libjack2
 , qt5
 , cmake
@@ -34,9 +35,11 @@ stdenv.mkDerivation rec {
   };
 
   src =
-    fetchGit {
-      url = "https://github.com/muse-sequencer/muse.git";
+    fetchFromGitHub {
+      owner = "muse-sequencer";
+      repo = "muse";
       rev = "02d9dc6abd757c3c1783fdd46dacd3c4ef2c0a6d";
+      sha256 = "0pn0mcg79z3bhjwxbss3ylypdz3gg70q5d1ij3x8yw65ryxbqf51";
     };
 
 
