From: "bivsk" <bivsk@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireguard-tools: fix freebsd cross compilation
Date: Tue, 15 Dec 2026 06:47:57 +0000
Message-ID: <602654.patch.c6c2ece4524d@nixpkgs.nixlore.dev>
In-Reply-To: <602654@nixpkgs.nixlore.dev>
References: <602654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602654/commits/c6c2ece4524d157f860ab2cc90a53918357682f6
X-GitHub-Login: bivsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireguard-tools/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wireguard-tools/package.nix b/pkgs/by-name/wi/wireguard-tools/package.nix
index 025e1b9912b7..e78a055cc742 100644
--- a/pkgs/by-name/wi/wireguard-tools/package.nix
+++ b/pkgs/by-name/wi/wireguard-tools/package.nix
@@ -9,6 +9,7 @@
   openresolv,
   procps,
   bash,
+  freebsd,
   wireguard-go,
 }:
 
@@ -30,9 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = [ bash ];
+  buildInputs = [ bash ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [ freebsd.libnv ];
 
   makeFlags = [
+    "PLATFORM=${stdenv.hostPlatform.parsed.kernel.name}"
     "DESTDIR=$(out)"
     "PREFIX=/"
     "WITH_BASHCOMPLETION=yes"
