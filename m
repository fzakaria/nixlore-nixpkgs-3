From: "Ingo Blechschmidt" <iblech@speicherleck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tikzit: 2.1 -> 2.1.4
Date: Fri, 08 Mar 2019 12:25:42 +0000
Message-ID: <57071.patch.d65a17d675bf@nixpkgs.nixlore.dev>
In-Reply-To: <57071@nixpkgs.nixlore.dev>
References: <57071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57071/commits/d65a17d675bfdbf92ebbefbbd2a0bca3835c9926
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tikzit/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/typesetting/tikzit/default.nix b/pkgs/tools/typesetting/tikzit/default.nix
index 69e3995bf624..c040677118e9 100644
--- a/pkgs/tools/typesetting/tikzit/default.nix
+++ b/pkgs/tools/typesetting/tikzit/default.nix
@@ -2,18 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "tikzit-${version}";
-  version = "2.1";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
     owner = "tikzit";
     repo = "tikzit";
-    # We don't reference the revision by the appropriate tag (v2.1) here,
-    # as the version of that tag still has the old version number in the
-    # relevant header file. This would cause a bad user experience, as
-    # "Help > About" would still display the old version number even though
-    # we indeed ship the new version 2.1.
-    rev = "97c2a2a7ecae12bf376558997805c24c3b6e3e07";
-    sha256 = "0sbgijbln18gac9989x484r62jlxyagkq0ap0fvzislrkac4z3y9";
+    rev = "v2.1.4";
+    sha256 = "121pgl2cdkksw48mjg6hzk7324ax6iw6fq7q3v1kdgwm8rwxm1fl";
   };
 
   nativeBuildInputs = [ qmake qttools flex bison ];
