From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulseeffects: Disable for aarch64-linux
Date: Thu, 02 May 2019 02:28:33 +0000
Message-ID: <60705.patch.06b7e1e922e2@nixpkgs.nixlore.dev>
In-Reply-To: <60705@nixpkgs.nixlore.dev>
References: <60705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60705/commits/06b7e1e922e24338aaa0c3740ee92e542c5a0f2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never succeeded, platform is not supported by pulseeffects
---
 pkgs/applications/audio/pulseeffects/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/pulseeffects/default.nix b/pkgs/applications/audio/pulseeffects/default.nix
index d95e05824ea1..71b9d3442463 100644
--- a/pkgs/applications/audio/pulseeffects/default.nix
+++ b/pkgs/applications/audio/pulseeffects/default.nix
@@ -107,5 +107,6 @@ in stdenv.mkDerivation rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ jtojnar ];
     platforms = platforms.linux;
+    badPlatforms = [ "aarch64-linux" ];
   };
 }
