From: "SimplyMao" <maoirymden@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: fix dinit service installation
Date: Tue, 29 Dec 2026 14:36:49 +0000
Message-ID: <608951.patch.45a52865ffb8@nixpkgs.nixlore.dev>
In-Reply-To: <608951@nixpkgs.nixlore.dev>
References: <608951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608951/commits/45a52865ffb8489ec584e8f28373ab8e18a5a7a3
X-GitHub-Login: SimplyMao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/ni/niri/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index d75fc064115c..730bd8ace009 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -93,7 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm0644 resources/niri{-shutdown.target,.service} -t $out/lib/systemd/user
   ''
   + lib.optionalString withDinit ''
-    install -Dm0644 resources/dinit/niri{-shutdown,} -t $out/lib/dinit.d/user
+    install -Dm0644 resources/dinit/niri{,.target} -t $out/lib/dinit.d/user
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd $pname \
