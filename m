From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-combined: disable amazonImage
Date: Wed, 23 Dec 2026 07:00:26 +0000
Message-ID: <606298.patch.887fc1314218@nixpkgs.nixlore.dev>
In-Reply-To: <606298@nixpkgs.nixlore.dev>
References: <606298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606298/commits/887fc131421819c77050d2886b01e97f47b85dd4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 308a674c1072..0829526a42bd 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -72,7 +72,7 @@ rec {
         [ "nixos.channel" ]
         (onFullSupported "nixos.dummy")
         (onAllSupported "nixos.iso_minimal")
-        (onSystems [ "x86_64-linux" "aarch64-linux" ] "nixos.amazonImage")
+        #(onSystems [ "x86_64-linux" "aarch64-linux" ] "nixos.amazonImage") # https://hydra.nixos.org/build/357915542/step/27/log
         (onFullSupported "nixos.iso_graphical")
         (onFullSupported "nixos.manual")
         (onSystems [ "aarch64-linux" ] "nixos.sd_image")
