From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] physlock: git-20150126 -> 0.5
Date: Tue, 06 Dec 2016 21:00:00 +0000
Message-ID: <20951.patch.999f2fe3f138@nixpkgs.nixlore.dev>
In-Reply-To: <20951@nixpkgs.nixlore.dev>
References: <20951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20951/commits/999f2fe3f138eff135bc1c9d022cf60c0d441c91
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/physlock/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/misc/screensavers/physlock/default.nix b/pkgs/misc/screensavers/physlock/default.nix
index 683b70120580..c4703b057798 100644
--- a/pkgs/misc/screensavers/physlock/default.nix
+++ b/pkgs/misc/screensavers/physlock/default.nix
@@ -1,13 +1,11 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchurl  }:
 
 stdenv.mkDerivation rec {
-  version = "git-20150126";
-  name = "physlock-${version}";
-  src = fetchFromGitHub {
-    owner  = "muennich";
-    repo   = "physlock";
-    rev    = "b64dccc8c22710f8bf01eb5419590cdb0e65cabb";
-    sha256 = "1dapkwj3y6bb4j8q4glms7zsqm7drr37nrnr30sbahwq67rnvzcc";
+  version = "0.5";
+  name = "physlock-v${version}";
+  src = fetchurl {
+    url = "http://github.com/muennich/physlock/archive/v${version}.tar.gz";
+    sha256 = "10l7amxn8lrjzlyfidn5075c8970gf2rvgcnyyfqgcxzx6mp6n1r";
   };
 
   preConfigure = ''
