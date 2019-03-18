From: "Mark Gardner" <mkg@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Removed redundant packaging of file-rename
Date: Mon, 18 Mar 2019 17:49:06 +0000
Message-ID: <57866.patch.f277e061d463@nixpkgs.nixlore.dev>
In-Reply-To: <57866@nixpkgs.nixlore.dev>
References: <57866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57866/commits/f277e061d463be0fb9e251e7650f845724dd9699
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rename/default.nix | 18 ------------------
 1 file changed, 18 deletions(-)
 delete mode 100644 pkgs/tools/misc/rename/default.nix

diff --git a/pkgs/tools/misc/rename/default.nix b/pkgs/tools/misc/rename/default.nix
deleted file mode 100644
index 89f76bb9b1b1..000000000000
--- a/pkgs/tools/misc/rename/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ stdenv, fetchFromGitHub, perlPackages }:
-
-perlPackages.buildPerlPackage rec {
-  name = "rename-${version}";
-  version = "1.9";
-  outputs = [ "out" ];
-  src = fetchFromGitHub {
-    owner = "pstray";
-    repo = "rename";
-    rev = "d46f1d0ced25dc5849acb5d5974a3e2e9d97d536";
-    sha256 = "0qahs1cqfaci2hdf1xncrz4k0z5skkfr43apnm3kybs7za33apzw";
-  };
-  meta = with stdenv.lib; {
-    description = "Rename files according to a Perl rewrite expression";
-    maintainers = with maintainers; [ mkg ];
-    license = with licenses; [ gpl1Plus ];
-  };
-}
