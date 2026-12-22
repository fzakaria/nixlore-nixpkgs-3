From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libarchive: re-enable checks on musl
Date: Tue, 22 Dec 2026 06:02:10 +0000
Message-ID: <605866.patch.31d8c590a95c@nixpkgs.nixlore.dev>
In-Reply-To: <605866@nixpkgs.nixlore.dev>
References: <605866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605866/commits/31d8c590a95c8a44d02de6fdfe2e27ea41eb9d8c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 3.8.10, upstream tests verify that a locale can convert the
expected characters. On musl, setlocale can accept unsupported locales.

https://github.com/libarchive/libarchive/pull/3514

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libarchive/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index b31b04d8792e..ce38cf7e8bde 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -143,8 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
     am_cv_func_iconv_works = "yes";
   };
 
-  # https://github.com/libarchive/libarchive/issues/1475
-  doCheck = !stdenv.hostPlatform.isMusl;
+  doCheck = true;
 
   preCheck = ''
     # Need an UTF-8 locale for test_I test.
