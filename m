From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tack: fix nushell completion warning
Date: Sat, 02 Jan 2027 11:14:43 +0000
Message-ID: <610515.patch.932828ba1fb9@nixpkgs.nixlore.dev>
In-Reply-To: <610515@nixpkgs.nixlore.dev>
References: <610515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610515/commits/932828ba1fb968e55bf172d47cf05d3c30d68a0f
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tack/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
index 883944479725..8e60ae2fb736 100644
--- a/pkgs/by-name/ta/tack/package.nix
+++ b/pkgs/by-name/ta/tack/package.nix
@@ -45,6 +45,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --zsh     <(COMPLETE=zsh  ${tack}) \
         --fish    <(COMPLETE=fish ${tack}) \
         --nushell <(COMPLETE=nu   ${tack})
+
+      # TODO: remove once tack uses caress >= 0.3.1
+      substituteInPlace $out/share/nushell/vendor/autoload/tack.nu \
+      --replace-fail '{|spans|' '{|place| let spans = $place.command;'
     ''
   );
 
