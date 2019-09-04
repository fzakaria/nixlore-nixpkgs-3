From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] addressing review
Date: Wed, 04 Sep 2019 08:18:50 +0000
Message-ID: <68092.patch.e083fbb831b2@nixpkgs.nixlore.dev>
In-Reply-To: <68092@nixpkgs.nixlore.dev>
References: <68092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68092/commits/e083fbb831b26ac2e3325ec963e6d9c9569dbe66
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mptcp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mptcp/default.nix b/nixos/modules/services/networking/mptcp/default.nix
index 7613b820786d..25455dfe04b8 100644
--- a/nixos/modules/services/networking/mptcp/default.nix
+++ b/nixos/modules/services/networking/mptcp/default.nix
@@ -55,7 +55,9 @@ in
     }
 
     (mkIf (!config.networking.networkmanager.enable) {
-      warnings = [ "You have `networkmanager` disabled. Expect things to break." ];
+      warnings = [
+        "You have `networkmanager` disabled. MPTCP may not be able to use all interfaces."
+      ];
     })
 
     # if networkmanager is enabled, handle routing tables
