From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mir_2_15: Fix compat with nettle 4.x
Date: Mon, 28 Dec 2026 02:15:43 +0000
Message-ID: <608301.patch.21363dd883c7@nixpkgs.nixlore.dev>
In-Reply-To: <608301@nixpkgs.nixlore.dev>
References: <608301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608301/commits/21363dd883c7d15b40ad4b64de9ecc98ccc4e42e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 23b41b08e04d..b595e4773ede 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -92,8 +92,12 @@ stdenv.mkDerivation (
         --replace-fail '/usr/bin/Xwayland' '${lib.getExe xwayland}'
     ''
     # MirCookie code needs cstdint header, was previously getting implicitly pulled in
+    # Nettle 4.x dropped the size argument to *_digest functions. Only used in mircookie.
     + lib.optionalString (lib.strings.versionOlder version "2.17.0") ''
       sed -i -e '/#define MIR_SERVER_H_/a #include <cstdint>' src/include/server/mir/server.h
+
+      substituteInPlace src/cookie/authority.cpp \
+        --replace-fail 'hmac_sha256_digest(&ctx, mac.size()' 'hmac_sha256_digest(&ctx'
     ''
     + lib.optionalString (lib.strings.versionOlder version "2.18.0") ''
 
