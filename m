From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hg-git: disable with python3
Date: Tue, 14 Nov 2017 04:49:43 +0000
Message-ID: <31647.patch.ca844436268e@nixpkgs.nixlore.dev>
In-Reply-To: <31647@nixpkgs.nixlore.dev>
References: <31647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31647/commits/ca844436268eed6fbfd4c15558c9848581fcadec
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not importable from Python 3 and it is a plugin for mercurial, which is a
Python 2 application.
---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 88a55e6b8dd7..6606dee344db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8032,6 +8032,7 @@ in {
   hg-git = buildPythonPackage rec {
     name = "hg-git-${version}";
     version = "0.8.10";
+    disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/h/hg-git/${name}.tar.gz";
