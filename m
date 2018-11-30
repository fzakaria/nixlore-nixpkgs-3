From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.gidgethub: refactor fix broken package
Date: Fri, 30 Nov 2018 13:29:28 +0000
Message-ID: <51279.patch.74b7ddc3a944@nixpkgs.nixlore.dev>
In-Reply-To: <51279@nixpkgs.nixlore.dev>
References: <51279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51279/commits/74b7ddc3a944891f7f7f2281e9b25b6b4c22707d
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gidgethub/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/gidgethub/default.nix b/pkgs/development/python-modules/gidgethub/default.nix
index 721f8cb800ed..4be26fe0e121 100644
--- a/pkgs/development/python-modules/gidgethub/default.nix
+++ b/pkgs/development/python-modules/gidgethub/default.nix
@@ -16,6 +16,7 @@
 buildPythonPackage rec {
   pname = "gidgethub";
   version = "3.0.0";
+  format = "flit";
 
   disabled = pythonOlder "3.6";
 
