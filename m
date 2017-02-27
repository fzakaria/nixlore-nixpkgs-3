From: "Tom Smeets" <Tom.TSmeets@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add --no-bg option for fractalart
Date: Mon, 27 Feb 2017 06:50:08 +0000
Message-ID: <23231.patch.786f84e7fd1b@nixpkgs.nixlore.dev>
In-Reply-To: <23231@nixpkgs.nixlore.dev>
References: <23231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23231/commits/786f84e7fd1bff7af238c5d487d853270ec2e8fd
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/fractalart.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/fractalart.nix b/nixos/modules/services/x11/fractalart.nix
index 757d476b0186..af8b8f2707db 100644
--- a/nixos/modules/services/x11/fractalart.nix
+++ b/nixos/modules/services/x11/fractalart.nix
@@ -30,7 +30,7 @@ in {
       wantedBy = [ "default.target" ];
       serviceConfig = {
         Type = "oneshot";
-        ExecStart = "${pkgs.haskellPackages.FractalArt}/bin/FractalArt -w ${toString cfg.width} -h ${toString cfg.height} -f .background-image";
+        ExecStart = "${pkgs.haskellPackages.FractalArt}/bin/FractalArt --no-bg -w ${toString cfg.width} -h ${toString cfg.height} -f .background-image";
       };
     };
   };
