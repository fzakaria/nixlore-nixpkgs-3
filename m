From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webargs: fix build
Date: Sat, 26 Dec 2026 20:27:20 +0000
Message-ID: <607756.patch.079107e504fa@nixpkgs.nixlore.dev>
In-Reply-To: <607756@nixpkgs.nixlore.dev>
References: <607756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607756/commits/079107e504fa63f386612923dbaa448386d9677d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webargs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/webargs/default.nix b/pkgs/development/python-modules/webargs/default.nix
index ba24448c9689..76db651c2062 100644
--- a/pkgs/development/python-modules/webargs/default.nix
+++ b/pkgs/development/python-modules/webargs/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   dependencies = [
     marshmallow
     packaging
