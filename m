From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gettext: fix static builds on FreeBSD
Date: Mon, 21 Dec 2026 23:32:12 +0000
Message-ID: <605764.patch.694dc34b9ed6@nixpkgs.nixlore.dev>
In-Reply-To: <605764@nixpkgs.nixlore.dev>
References: <605764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605764/commits/694dc34b9ed6b1c143dac5f948e876e9d29b76d0
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/libraries/gettext/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index aa242f4e262a..3d3fee51ec2c 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -37,6 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--disable-csharp"
   ]
+  # FreeBSD's libc.a exposes a private random_r.
+  ++ lib.optional (
+    stdenv.hostPlatform.isFreeBSD && stdenv.hostPlatform.isStatic
+  ) "ac_cv_func_random_r=no"
   ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     # On cross building, gettext supposes that the wchar.h from libc
     # does not fulfill gettext needs, so it tries to work with its
