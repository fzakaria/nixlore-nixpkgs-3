From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnugrep: fix static builds on FreeBSD
Date: Mon, 21 Dec 2026 23:32:13 +0000
Message-ID: <605764.patch.09b9c5bdc961@nixpkgs.nixlore.dev>
In-Reply-To: <605764@nixpkgs.nixlore.dev>
References: <605764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605764/commits/09b9c5bdc961bf4bc119c30e885b576659a18f4a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/gn/gnugrep/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gn/gnugrep/package.nix b/pkgs/by-name/gn/gnugrep/package.nix
index 191b30fd6125..239bab0a143d 100644
--- a/pkgs/by-name/gn/gnugrep/package.nix
+++ b/pkgs/by-name/gn/gnugrep/package.nix
@@ -56,6 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  # FreeBSD's libc.a exposes a private random_r.
+  configureFlags = lib.optional (
+    stdenv.hostPlatform.isFreeBSD && stdenv.hostPlatform.isStatic
+  ) "ac_cv_func_random_r=no";
+
   # cygwin: FAIL: multibyte-white-space
   # freebsd: FAIL mb-non-UTF8-performance
   # aarch32: fails 'stack-overflow' when run on qemu under x86_64
