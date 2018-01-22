From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flex: patch around attempt to regen manpage, fix cross
Date: Mon, 22 Jan 2018 22:52:51 +0000
Message-ID: <34170.patch.67be78f12901@nixpkgs.nixlore.dev>
In-Reply-To: <34170@nixpkgs.nixlore.dev>
References: <34170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34170/commits/67be78f1290184ab8ad4a9e54460ae0e2cce6f6f
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/flex/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
index 0b4312966114..0b4d8cbfc564 100644
--- a/pkgs/development/tools/parsing/flex/default.nix
+++ b/pkgs/development/tools/parsing/flex/default.nix
@@ -29,10 +29,11 @@ stdenv.mkDerivation rec {
   '';
 
   crossAttrs = {
-
     # disable tests which can't run on build machine
     postPatch = ''
-      substituteInPlace Makefile.in --replace "tests" " ";
+      substituteInPlace Makefile.in --replace "tests" " "
+
+      substituteInPlace doc/Makefile.am --replace 'flex.1: $(top_srcdir)/configure.ac' 'flex.1: '
     '';
 
     preConfigure = ''
