From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] quick-lookup: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:52:35 +0000
Message-ID: <605511.patch.36d7203a2543@nixpkgs.nixlore.dev>
In-Reply-To: <605511@nixpkgs.nixlore.dev>
References: <605511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605511/commits/36d7203a2543442ee61ac0703c13e99149952476
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/qu/quick-lookup/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qu/quick-lookup/package.nix b/pkgs/by-name/qu/quick-lookup/package.nix
index 0a463db059b0..2f559240d99d 100644
--- a/pkgs/by-name/qu/quick-lookup/package.nix
+++ b/pkgs/by-name/qu/quick-lookup/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'gtk-update-icon-cache' 'gtk4-update-icon-cache'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
