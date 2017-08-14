From: "Le Zhang" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix broken patch url in pkgs/tools/misc/fontforge/default.nix #28270
Date: Mon, 14 Aug 2017 20:18:03 +0000
Message-ID: <28272.patch.500323a45369@nixpkgs.nixlore.dev>
In-Reply-To: <28272@nixpkgs.nixlore.dev>
References: <28272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28272/commits/500323a45369fa46d15a2a90b0f054e49fa9333c
X-GitHub-Login: lzhang10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fontforge/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
index ca636420854a..8d18ec3a1364 100644
--- a/pkgs/tools/misc/fontforge/default.nix
+++ b/pkgs/tools/misc/fontforge/default.nix
@@ -20,9 +20,9 @@ stdenv.mkDerivation rec {
 
   patches = [(fetchpatch {
     name = "use-system-uthash.patch";
-    url = "http://pkgs.fedoraproject.org/cgit/fontforge.git/plain/"
-      + "fontforge-20140813-use-system-uthash.patch?id=8bdf933";
-    sha256 = "0n8i62qv2ygfii535rzp09vvjx4qf9zp5qq7qirrbzm1l9gykcjy";
+    url = "https://src.fedoraproject.org/rpms/fontforge/raw/master/f/"
+        + "fontforge-20140813-use-system-uthash.patch";
+    sha256 = "0v56mrya2453ml30q3l4g0pmw7vm8hpllzl1y26parj3mv4529xc";
   })];
   patchFlags = "-p0";
 
