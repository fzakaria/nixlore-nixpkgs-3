From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lz4: 1.9.0 -> 1.9.1
Date: Thu, 18 Apr 2019 03:29:15 +0000
Message-ID: <59812.patch.bd361bc2657c@nixpkgs.nixlore.dev>
In-Reply-To: <59812@nixpkgs.nixlore.dev>
References: <59812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59812/commits/bd361bc2657cb3e1cb07fcdeb4692e5829dabb93
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes read out-of-bounds issue w/1.9.0
---
 pkgs/tools/compression/lz4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
index 1a89bde05599..3ca56e91a9ec 100644
--- a/pkgs/tools/compression/lz4/default.nix
+++ b/pkgs/tools/compression/lz4/default.nix
@@ -4,10 +4,10 @@
 
 stdenv.mkDerivation rec {
   name = "lz4-${version}";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
-    sha256 = "1im25h77dzllcdy7x5q49rsnfggm4hzjdgjwvn3xccdjbbjz93h4";
+    sha256 = "1l1caxrik1hqs40vj3bpv1pikw6b74cfazv5c0v6g48zpcbmshl0";
     rev = "v${version}";
     repo = "lz4";
     owner = "lz4";
