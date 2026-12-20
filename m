From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: link shared modules against libc on OpenBSD
Date: Sun, 20 Dec 2026 05:41:41 +0000
Message-ID: <604945.patch.0e57b03d7c18@nixpkgs.nixlore.dev>
In-Reply-To: <604945@nixpkgs.nixlore.dev>
References: <604945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604945/commits/0e57b03d7c18698f81c3274f39241faa68a6d663
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/libraries/openssl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 1d6e584b2f1e..ec11c3114121 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -227,6 +227,8 @@ let
       # intent was that this would be configured properly automatically,
       # but that doesn't appear to be the case.
       ++ lib.optional stdenv.hostPlatform.isOpenBSD "no-devcryptoeng"
+      # OpenBSD's Clang omits libc for shared modules, which OpenSSL links with -z defs.
+      ++ lib.optional (stdenv.hostPlatform.isOpenBSD && !static) "-lc"
       ++ lib.optionals (stdenv.hostPlatform.isMips && stdenv.hostPlatform ? gcc.arch) [
         # This is necessary in order to avoid openssl adding -march
         # flags which ultimately conflict with those added by
