From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix date and rev
Date: Thu, 15 Feb 2018 16:03:43 +0000
Message-ID: <35008.patch.7e3632bae7e1@nixpkgs.nixlore.dev>
In-Reply-To: <35008@nixpkgs.nixlore.dev>
References: <35008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35008/commits/7e3632bae7e1d94141f2937104dc5f686d038dca
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/caprice32/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
index 16313f968447..f2043d9ae5db 100644
--- a/pkgs/misc/emulators/caprice32/default.nix
+++ b/pkgs/misc/emulators/caprice32/default.nix
@@ -3,15 +3,15 @@
 stdenv.mkDerivation rec {
 
   pname = "caprice32";
-  version = "20170210";
+  version = "20180210";
   rev = "53de69543300f81af85df32cbd21bb5c68cab61e";
   short_rev = "${builtins.substring 0 7 rev}";
   name = "${pname}-${version}-${short_rev}";
 
   src = fetchFromGitHub {
     owner = "ColinPitrat";
-    repo  = "${rev}";
-    rev = "53de69543300f81af85df32cbd21bb5c68cab61e";
+    repo  = "caprice32";
+    rev = "${rev}";
     sha256 = "12yv56blm49qmshpk4mgc802bs51wv2ra87hmcbf2wxma39c45fy";
   };
 
