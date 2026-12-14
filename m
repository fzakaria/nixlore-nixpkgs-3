From: "Malpiszonekx4" <55206564+Malpiszonekx4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kilo: fix build
Date: Mon, 14 Dec 2026 18:13:27 +0000
Message-ID: <602420.patch.a97e1a0cdb9c@nixpkgs.nixlore.dev>
In-Reply-To: <602420@nixpkgs.nixlore.dev>
References: <602420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602420/commits/a97e1a0cdb9c954c7d4e4c9abf415b249a385124
X-GitHub-Login: Malpiszonekx4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214181327.W1e87DpGF_rgRy0jOl7sSHp-KDxy4coU4-BalvTQeXA@z>

Skips pinned version check of Bun introduced to mitigate the eMudhra
cert issue. Nixpkgs unstable ships a newer version of Bun so the check
fails.
---
 pkgs/by-name/ki/kilo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ki/kilo/package.nix b/pkgs/by-name/ki/kilo/package.nix
index 228bb8005ba9..528c7db32100 100644
--- a/pkgs/by-name/ki/kilo/package.nix
+++ b/pkgs/by-name/ki/kilo/package.nix
@@ -95,6 +95,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     substituteInPlace packages/opencode/script/build.ts \
       --replace-fail 'await $`patchelf --set-interpreter ''${interpreter} dist/''${name}/bin/kilo`' \
                      'await $`true`'
+
+    # Skip pinned Bun version check. May need to be changed if https://github.com/Kilo-Org/kilocode/pull/16539 gets merged.
+    substituteInPlace packages/opencode/script/build.ts \
+      --replace-warn 'if (Bun.revision !== KiloBun.pin.revision) {' \
+                     'if (false) {'
   '';
 
   configurePhase = ''
