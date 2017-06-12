From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rebulk: 0.8.2 -> 0.9.0
Date: Mon, 12 Jun 2017 15:41:11 +0000
Message-ID: <26534.patch.157223b968cc@nixpkgs.nixlore.dev>
In-Reply-To: <26534@nixpkgs.nixlore.dev>
References: <26534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26534/commits/157223b968cc05f42e630cf7f745ba78b6f8c776
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to build guessit-2.1.4:
[...]
creating build/bdist.linux-x86_64/wheel/guessit-2.1.4.dist-info/WHEEL
installing
/tmp/nix-build-python2.7-guessit-2.1.4.drv-0/guessit-2.1.4/dist /tmp/nix-build-python2.7-guessit-2.1.4.drv-0/guessit-2.1.4
Processing ./guessit-2.1.4-py2-none-any.whl
Collecting rebulk>=0.9.0 (from guessit==2.1.4)
  Could not find a version that satisfies the requirement rebulk>=0.9.0 (from guessit==2.1.4) (from versions: )
No matching distribution found for rebulk>=0.9.0 (from guessit==2.1.4)
builder for ‘/nix/store/cnaxh7bmxwmks2vnfqis2xb23gvjsh92-python2.7-guessit-2.1.4.drv’ failed with exit code 1
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87c469c937fc..3ea22e90eb2e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11914,12 +11914,12 @@ in {
   guessit = callPackage ../development/python-modules/guessit { };
 
   rebulk = buildPythonPackage rec {
-    version = "0.8.2";
+    version = "0.9.0";
     name = "rebulk-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/r/rebulk/${name}.tar.gz";
-      sha256 = "8c09901bda7b79a21d46faf489d67d017aa54d38bdabdb53f824068a6640401a";
+      sha256 = "1sw516ihfrb7i9bfl1n3049akvb23mpsk3llh7w3xfnbvkfrpip0";
     };
 
     # Some kind of trickery with imports that doesn't work.
