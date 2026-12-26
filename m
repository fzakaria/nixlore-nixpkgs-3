From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circus: fix build
Date: Sat, 26 Dec 2026 20:06:29 +0000
Message-ID: <607744.patch.e24343bb31d0@nixpkgs.nixlore.dev>
In-Reply-To: <607744@nixpkgs.nixlore.dev>
References: <607744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607744/commits/e24343bb31d0632242de30a78976d5722ea99d1c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/circus/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/circus/default.nix b/pkgs/development/python-modules/circus/default.nix
index ca482a1802e1..4231c6075bc3 100644
--- a/pkgs/development/python-modules/circus/default.nix
+++ b/pkgs/development/python-modules/circus/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   dependencies = [
     psutil
     pyzmq
