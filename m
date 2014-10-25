From: "Raffael Mancini" <raffael@mancini.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python-box2d: disable for python > 2.7
Date: Sat, 25 Oct 2014 15:08:34 +0000
Message-ID: <4660.patch.b1dfef0f87a5@nixpkgs.nixlore.dev>
In-Reply-To: <4660@nixpkgs.nixlore.dev>
References: <4660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4660/commits/b1dfef0f87a55d6005002fd5cc94ba2fd037e8ca
X-GitHub-Login: sepi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 790015af2e63..000ff72bd48d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1059,6 +1059,7 @@ let
   box2d = buildPythonPackage rec {
     name = "box2d-${version}";
     version = "2.3b0";
+    disabled = (!isPy27);
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/B/Box2D/Box2D-2.3b0.zip";
