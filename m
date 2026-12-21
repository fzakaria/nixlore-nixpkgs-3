From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxcrypt: fix shared library build on OpenBSD
Date: Mon, 21 Dec 2026 06:30:01 +0000
Message-ID: <605358.patch.287c063c8b20@nixpkgs.nixlore.dev>
In-Reply-To: <605358@nixpkgs.nixlore.dev>
References: <605358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605358/commits/287c063c8b20e746e75355a404f8f7f53f88a571
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libxcrypt/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libxcrypt/package.nix b/pkgs/by-name/li/libxcrypt/package.nix
index 52fe50a5a980..a002b319fae0 100644
--- a/pkgs/by-name/li/libxcrypt/package.nix
+++ b/pkgs/by-name/li/libxcrypt/package.nix
@@ -57,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
     # fixes: can't build x86_64-w64-mingw32 shared library unless -no-undefined is specified
     ++ lib.optionals stdenv.hostPlatform.isPE [ "LDFLAGS+=-no-undefined" ]
 
+    # OpenBSD needs explicit libc linkage with -z defs. Libtool strips a bare -lc.
+    ++ lib.optionals (stdenv.hostPlatform.isOpenBSD && !stdenv.hostPlatform.isStatic) [
+      "libcrypt_la_LIBADD=-Wl,-lc"
+    ]
+
     # lld 17 sets `--no-undefined-version` by default and `libxcrypt`'s
     # version script unconditionally lists legacy compatibility symbols, even
     # when not exported: https://github.com/besser82/libxcrypt/issues/181
