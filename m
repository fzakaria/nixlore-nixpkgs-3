From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pythonPackages.sphinx: add note
Date: Sat, 02 Apr 2016 08:32:01 +0000
Message-ID: <14389.patch.15e5b8317470@nixpkgs.nixlore.dev>
In-Reply-To: <14389@nixpkgs.nixlore.dev>
References: <14389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14389/commits/15e5b83174700daf23a711fdfec72719dffcfc63
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 561c8e05794b..24279c41088d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20536,6 +20536,9 @@ in modules // {
   sphinx = buildPythonPackage (rec {
     name = "Sphinx-1.3.6";
 
+    # 1.4 is broken
+    # https://github.com/sphinx-doc/sphinx/issues/2394
+
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/S/Sphinx/${name}.tar.gz";
       sha256 = "12pzlfkjjlwgvsj56k0y809jpx5mgcs9548k1l4kdbr028ifjfqb";
