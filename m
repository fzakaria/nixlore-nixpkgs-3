From: "tv" <tv@shackspace.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkg highlight: fix conf_dir
Date: Thu, 18 Jun 2015 14:10:21 +0000
Message-ID: <8385.patch.40cfd55cdf0f@nixpkgs.nixlore.dev>
In-Reply-To: <8385@nixpkgs.nixlore.dev>
References: <8385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8385/commits/40cfd55cdf0f9f9f2a27ed286761bdf9dd662e9d
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/highlight/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
index 585f501e1fcd..debf862672ce 100644
--- a/pkgs/tools/text/highlight/default.nix
+++ b/pkgs/tools/text/highlight/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ getopt lua boost pkgconfig ];
 
-  preConfigure = ''makeFlags="PREFIX=$out conf_dir=$out/etc/highlight"'';
+  preConfigure = ''makeFlags="PREFIX=$out conf_dir=$out/etc/highlight/"'';
 
   meta = {
     description = "Source code highlighting tool";
