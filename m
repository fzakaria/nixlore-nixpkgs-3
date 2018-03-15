From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whois: fix darwin build
Date: Thu, 15 Mar 2018 16:53:03 +0000
Message-ID: <37124.patch.a1152710e9bf@nixpkgs.nixlore.dev>
In-Reply-To: <37124@nixpkgs.nixlore.dev>
References: <37124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37124/commits/a1152710e9bf791f58814128912ed4e30d2dac71
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/whois/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/whois/default.nix b/pkgs/tools/networking/whois/default.nix
index 6f37e88f4f6d..dcc1a55b9385 100644
--- a/pkgs/tools/networking/whois/default.nix
+++ b/pkgs/tools/networking/whois/default.nix
@@ -19,7 +19,8 @@ stdenv.mkDerivation rec {
       substituteInPlace $i --replace "prefix = /usr" "prefix = $out"
     done
 
-    substituteInPlace Makefile --replace "DEFS += HAVE_ICONV" "DEFS += HAVE_ICONV\nwhois_LDADD += -liconv"
+    substituteInPlace Makefile --replace "DEFS += -DHAVE_ICONV" \
+      "$(printf "%s\n%s" "DEFS += -DHAVE_ICONV" "whois_LDADD += -liconv")"
   '';
 
   makeFlags = [ "HAVE_ICONV=1" ];
