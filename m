From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coreutils: fix static builds on FreeBSD
Date: Mon, 21 Dec 2026 23:32:14 +0000
Message-ID: <605764.patch.254f70f1970c@nixpkgs.nixlore.dev>
In-Reply-To: <605764@nixpkgs.nixlore.dev>
References: <605764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605764/commits/254f70f1970c7e1cbef9a9f6225efe3ca9265352
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/co/coreutils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
index d649877a197e..d0b42547c40b 100644
--- a/pkgs/by-name/co/coreutils/package.nix
+++ b/pkgs/by-name/co/coreutils/package.nix
@@ -176,6 +176,8 @@ stdenv.mkDerivation (finalAttrs: {
   )
   ++ optional withOpenssl "--with-openssl"
   ++ optional stdenv.hostPlatform.isSunOS "ac_cv_func_inotify_init=no"
+  # FreeBSD's libc.a exposes a private random_r.
+  ++ optional (stdenv.hostPlatform.isFreeBSD && stdenv.hostPlatform.isStatic) "ac_cv_func_random_r=no"
   ++ optional withPrefix "--program-prefix=g"
   # the shipped configure script doesn't enable nls, but using autoreconfHook
   # does so which breaks the build
