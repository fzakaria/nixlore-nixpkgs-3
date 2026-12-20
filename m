From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libarchive: add libiconv on OpenBSD and MinGW
Date: Sun, 20 Dec 2026 15:25:05 +0000
Message-ID: <605089.patch.349b14d5ba21@nixpkgs.nixlore.dev>
In-Reply-To: <605089@nixpkgs.nixlore.dev>
References: <605089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605089/commits/349b14d5ba21d8ab72f34586c34a20f5a7656c7f
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libarchive/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index d15d1f944852..5f55aa683b70 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -8,6 +8,7 @@
   autoreconfHook,
   bzip2,
   glibcLocalesUtf8,
+  libiconv,
   lzo,
   openssl,
   pkg-config,
@@ -119,7 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
     acl
     attr
   ]
-  ++ lib.optional xarSupport libxml2;
+  ++ lib.optional xarSupport libxml2
+  ++ lib.optional (stdenv.hostPlatform.isOpenBSD || stdenv.hostPlatform.isMinGW) libiconv;
 
   # Without this, pkg-config-based dependencies are unhappy
   propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
