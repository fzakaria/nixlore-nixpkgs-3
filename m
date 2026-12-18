From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.webargs: fix build
Date: Fri, 18 Dec 2026 23:03:09 +0000
Message-ID: <604439.patch.bfac517798c5@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/bfac517798c52872d98abad25d2f8f89f5da6e6a
X-GitHub-Login: Merded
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
