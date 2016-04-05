From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] pythonPackages.sphinx: add note
Date: Tue, 05 Apr 2016 20:42:47 +0000
Message-ID: <14480.patch.b79f24043b01@nixpkgs.nixlore.dev>
In-Reply-To: <14480@nixpkgs.nixlore.dev>
References: <14480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14480/commits/b79f24043b0187e4d865cc80b485009f780907f3
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 15e5b83174700daf23a711fdfec72719dffcfc63)
---
 pkgs/top-level/python-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b5b8b0090f2..aacc58a58466 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20073,6 +20073,9 @@ in modules // {
   sphinx = buildPythonPackage (rec {
     name = "Sphinx-1.3.6";
 
+    # 1.4 is broken
+    # https://github.com/sphinx-doc/sphinx/issues/2394
+
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/S/Sphinx/${name}.tar.gz";
       sha256 = "12pzlfkjjlwgvsj56k0y809jpx5mgcs9548k1l4kdbr028ifjfqb";
