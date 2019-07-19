From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] use `pkg-config` for CFLAGS
Date: Fri, 19 Jul 2019 10:12:27 +0000
Message-ID: <65069.patch.2e2202b5e86b@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069/commits/2e2202b5e86b81c81109690cbb1aa970ad6ec85a
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 capt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/capt.nix b/capt.nix
index cd0d0efea299..50c18ca3200e 100644
--- a/capt.nix
+++ b/capt.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
 
     pushd statusui
       autoreconf -fi
-      CPPFLAGS=-I${libxml2.dev}/include/libxml2 \
+      CPPFLAGS=$(pkg-config --cflags libxml-2.0) \
         LIBS='-lpthread -lgdk-x11-2.0 -lgobject-2.0 -lglib-2.0 -latk-1.0 -lgdk_pixbuf-2.0' \
         ./autogen.sh --prefix=$out --disable-static
     popd
