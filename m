From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/release.nix: Add preferLocalBuild to makeNetboot result
Date: Tue, 16 Jan 2018 20:16:23 +0000
Message-ID: <33951.patch.8b8120ae450c@nixpkgs.nixlore.dev>
In-Reply-To: <33951@nixpkgs.nixlore.dev>
References: <33951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33951/commits/8b8120ae450cbf8b187478814d867bf1ea76a2e9
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index a6bc4a574499..c2e165e3f4db 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -107,6 +107,7 @@ let
           echo "file initrd $out/initrd" >> $out/nix-support/hydra-build-products
           echo "file ipxe $out/netboot.ipxe" >> $out/nix-support/hydra-build-products
         '';
+        preferLocalBuild = true;
       };
 
 
