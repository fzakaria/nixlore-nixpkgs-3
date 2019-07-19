From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] Add missing quotes
Date: Fri, 19 Jul 2019 10:12:17 +0000
Message-ID: <65069.patch.04211efb0e9b@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069/commits/04211efb0e9b6b7d335f9b857a03ad8e3f14ef52
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 capt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/capt.nix b/capt.nix
index 8e8f98d46ecc..b0918af48331 100644
--- a/capt.nix
+++ b/capt.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
       autoreconf -fi
       LDFLAGS=-L${cndrvcups-common}/usr/lib \
         LIBS='-lpthread -lgdk-x11-2.0 -lgobject-2.0 -lglib-2.0 -latk-1.0 -lgdk_pixbuf-2.0' \
-        CPPFLAGS=-I${cndrvcups-common}/usr/include -I${libxml2.dev}/include/libxml2 \
+        CPPFLAGS="-I${cndrvcups-common}/usr/include -I${libxml2.dev}/include/libxml2" \
         ./autogen.sh --prefix=$out/usr --disable-static
     popd
 
