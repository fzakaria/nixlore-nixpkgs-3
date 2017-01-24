From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible2: 2.2.0.0 -> 2.2.1.0
Date: Tue, 24 Jan 2017 09:07:47 +0000
Message-ID: <22085.patch.9b02319ed7a3@nixpkgs.nixlore.dev>
In-Reply-To: <22085@nixpkgs.nixlore.dev>
References: <22085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22085/commits/9b02319ed7a34df2827354f9b9471f26f7a54faa
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also mark ansible as broken since there is a serious CVE filed and no patch
is coming.
---
 pkgs/top-level/python-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1bd5aaa02c73..b3f07d0fbd11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -790,17 +790,18 @@ in modules // {
       license = with licenses; [ gpl3] ;
       maintainers = with maintainers; [ joamaki ];
       platforms = with platforms; linux ++ darwin;
+      broken = true;
     };
   };
 
   ansible2 = buildPythonPackage rec {
-    version = "2.2.0.0";
+    version = "2.2.1.0";
     name = "ansible-${version}";
     disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "http://releases.ansible.com/ansible/${name}.tar.gz";
-      sha256 = "11l5814inr44ammp0sh304rqx2382fr629c0pbwf0k1rjg99iwfr";
+      sha256 = "0gz9i30pdmkchi936ijy873k8di6fmf3v5rv551hxyf0hjkjx8b3";
     };
 
     prePatch = ''
