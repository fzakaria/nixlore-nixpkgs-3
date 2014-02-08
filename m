From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-xcb: fix hash
Date: Sat, 08 Feb 2014 02:56:05 +0000
Message-ID: <1704.patch.561378ad030e@nixpkgs.nixlore.dev>
In-Reply-To: <1704@nixpkgs.nixlore.dev>
References: <1704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1704/commits/561378ad030ef911b1aadf63678a21444a127e9a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-xcb/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/guile-modules/guile-xcb/default.nix b/pkgs/development/guile-modules/guile-xcb/default.nix
index a192025df697..fc02ab305a38 100644
--- a/pkgs/development/guile-modules/guile-xcb/default.nix
+++ b/pkgs/development/guile-modules/guile-xcb/default.nix
@@ -12,13 +12,8 @@ stdenv.mkDerivation {
   };
 
   src = fetchurl {
-    name = "guile-xcb-1.3.tar.gz";
-    sha256 = "1gna9h3536s880p4bd9n2jyh2a8igwya6x7v3vfx19f4rppmai60";
-
-    urls = [
-     "http://www.markwitmer.com/dist/guile-xcb-1.3.tar.gz"
-     "https://github.com/mwitmer/guile-xcb/archive/1.3.tar.gz"
-    ];
+    url = "http://www.markwitmer.com/dist/guile-xcb-1.3.tar.gz";
+    sha256 = "04dvbqdrrs67490gn4gkq9zk8mqy3mkls2818ha4p0ckhh0pm149";
   };
 
   buildInputs = [ pkgconfig guile texinfo ];
