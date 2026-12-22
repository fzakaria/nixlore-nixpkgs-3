From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libarchive: re-enable checks on musl
Date: Tue, 22 Dec 2026 06:02:10 +0000
Message-ID: <605866.patch.774f50e10964@nixpkgs.nixlore.dev>
In-Reply-To: <605866@nixpkgs.nixlore.dev>
References: <605866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605866/commits/774f50e109647f319b5aebe7108a0d6f533b428a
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
index dbcbc9e11440..476427830333 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -150,8 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
     am_cv_func_iconv_works = "yes";
   };
 
-  # https://github.com/libarchive/libarchive/issues/1475
-  doCheck = !stdenv.hostPlatform.isMusl;
+  doCheck = true;
 
   preCheck = ''
     # Need an UTF-8 locale for test_I test.
