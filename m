From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.networking: disable virtual test with networkd
Date: Tue, 25 Feb 2020 10:58:15 +0000
Message-ID: <81013.patch.be6598a6b69b@nixpkgs.nixlore.dev>
In-Reply-To: <81013@nixpkgs.nixlore.dev>
References: <81013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81013/commits/be6598a6b69b8e5548383b8a67a8b3d59803d280
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/networking.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 933a4451af92..b6d321a6f56c 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -463,7 +463,9 @@ let
         };
       };
 
-      testScript = ''
+      # The test is disabled for systemd-networkd.
+      # See the commit message of a3a441c.
+      testScript = optionalString (!networkd) ''
         targetList = """
         tap0: tap persist user 0
         tun0: tun persist user 0
