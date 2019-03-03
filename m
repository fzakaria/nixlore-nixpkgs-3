From: "ft" <git@f-t.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rpy2: fix nativeBuildInputs dependency on R
Date: Sun, 03 Mar 2019 07:18:25 +0000
Message-ID: <56769.patch.76d97b42caca@nixpkgs.nixlore.dev>
In-Reply-To: <56769@nixpkgs.nixlore.dev>
References: <56769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56769/commits/76d97b42caca3a8bf0e23010208d785a209a9448
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rpy2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rpy2/default.nix b/pkgs/development/python-modules/rpy2/default.nix
index 7ff5b0343ea1..771733126360 100644
--- a/pkgs/development/python-modules/rpy2/default.nix
+++ b/pkgs/development/python-modules/rpy2/default.nix
@@ -37,9 +37,9 @@ buildPythonPackage rec {
       else
         "1nrj8pgyxrwrfdrxzb4j3z1adjwjx1mr8d1n5cmrz4nhlzy8w7xr"; # 2.9.x
     };
+    nativeBuildInputs = [ R ];
     buildInputs = [
       readline
-      R
       pcre
       lzma
       bzip2
