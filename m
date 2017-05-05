From: "Vanessa McHale" <tmchale@wisc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] update tw-rs to 0.1.6
Date: Fri, 05 May 2017 00:06:26 +0000
Message-ID: <25514.patch.db7eb320dc27@nixpkgs.nixlore.dev>
In-Reply-To: <25514@nixpkgs.nixlore.dev>
References: <25514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25514/commits/db7eb320dc2797141def567f8add1b2f72a3475e
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tw-rs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/tw-rs/default.nix b/pkgs/misc/tw-rs/default.nix
index 899e3f2429e7..05aba048837b 100644
--- a/pkgs/misc/tw-rs/default.nix
+++ b/pkgs/misc/tw-rs/default.nix
@@ -2,17 +2,17 @@
 
 rustPlatform.buildRustPackage rec {
   name = "tw-rs-${version}";
-  version = "0.1.25";
+  version = "0.1.26";
 
   src = fetchFromGitHub {
     owner = "vmchale";
     repo = "tw-rs";
     rev = "${version}";
-    sha256 = "1xydb0f1q02pv7vs28gqwsgmn55gh8zic302fnvagm9dgdvaqv96";
-  };
+    sha256 = "1s1gk2wcs3792gdzrngksczz3gma5kv02ni2jqrhib8l6z8mg9ia";
+    };
   buildInputs = [ perl zlib openssl ];
 
-  depsSha256 = "1cgzh8bb0vvcfyzaw47xwm54w51xm7yw74s5pwrpfngdy3w9b4sp";
+  depsSha256 = "1lg1jh6f9w28i94vaj62r859g6raalxmxabvw7av6sqr0hr56p05";
 
   installPhase = ''
     mkdir -p $out/bin
