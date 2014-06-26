From: "Paul Woolcock" <pwoolcoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix jrnl derivation
Date: Thu, 26 Jun 2014 15:40:32 +0000
Message-ID: <3097.patch.87e165d4cfa7@nixpkgs.nixlore.dev>
In-Reply-To: <3097@nixpkgs.nixlore.dev>
References: <3097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3097/commits/87e165d4cfa7a847bf60d2844ece266a10b7f030
X-GitHub-Login: pwoolcoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/jrnl/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/jrnl/default.nix b/pkgs/applications/office/jrnl/default.nix
index 902d372eb9d3..a6e7ed37dff1 100644
--- a/pkgs/applications/office/jrnl/default.nix
+++ b/pkgs/applications/office/jrnl/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "bb47cc11d131ff337b5841952d71113291628efe3fbc00806f0bc58a9983fca8";
   };
 
-  propagatedBuildInputs = [
+  buildInputs = [
     pythonPackages.readline
     pythonPackages.parsedatetime
     pythonPackages.pytz
@@ -22,5 +22,7 @@ buildPythonPackage rec {
   meta = {
     description = "A command line journal application that stores your journal in a plain text file";
     homepage = "http://maebert.github.io/jrnl";
+    license = "MIT";
+    platforms = stdenv.lib.platforms.unix;
   };
 }
