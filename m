From: "roxma" <roxma@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix proxychains ld flags, add -ldl
Date: Sat, 12 Nov 2016 03:23:31 +0000
Message-ID: <20355.patch.6fcef92a38e9@nixpkgs.nixlore.dev>
In-Reply-To: <20355@nixpkgs.nixlore.dev>
References: <20355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20355/commits/6fcef92a38e98725c1e1b7dd8d9b1c6157ff6970
X-GitHub-Login: roxma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/proxychains/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/networking/proxychains/default.nix b/pkgs/tools/networking/proxychains/default.nix
index ed19f9d1674f..0c6df85dd952 100644
--- a/pkgs/tools/networking/proxychains/default.nix
+++ b/pkgs/tools/networking/proxychains/default.nix
@@ -16,4 +16,10 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.gpl2Plus;
     platforms = stdenv.lib.platforms.linux;
   };
+
+  preConfigure = ''
+  # patch, add -ldl flag
+  sed -i Makefile -e '/-lpthread/a LDFLAGS+=-ldl'
+  '';
+
 }
