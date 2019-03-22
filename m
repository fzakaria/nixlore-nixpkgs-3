From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bleachbit: don't run tests, or pretend to do so
Date: Fri, 22 Mar 2019 22:35:36 +0000
Message-ID: <58152.patch.5be54d01c867@nixpkgs.nixlore.dev>
In-Reply-To: <58152@nixpkgs.nixlore.dev>
References: <58152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58152/commits/5be54d01c8671cde6f6caec11d5166b6ed675a6e
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bleachbit/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/misc/bleachbit/default.nix b/pkgs/applications/misc/bleachbit/default.nix
index c79a98ef7168..3f13972de9bb 100644
--- a/pkgs/applications/misc/bleachbit/default.nix
+++ b/pkgs/applications/misc/bleachbit/default.nix
@@ -22,10 +22,6 @@ pythonPackages.buildPythonApplication rec {
 
   installFlags = [ "prefix=${placeholder "out"}" ];
 
-  doCheck = true;
-
-  checkTarget = "tests";
-
   propagatedBuildInputs = with pythonPackages; [ pygtk ];
 
   meta = {
