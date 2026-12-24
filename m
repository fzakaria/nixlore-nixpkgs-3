From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.odhcpd: pin br0's MAC address
Date: Thu, 24 Dec 2026 04:01:47 +0000
Message-ID: <606771.patch.a1a630b3d48e@nixpkgs.nixlore.dev>
In-Reply-To: <606771@nixpkgs.nixlore.dev>
References: <606771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606771/commits/a1a630b3d48e721b14e9b2c58e161cf3758bcf1f
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/odhcpd/interfaces.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/odhcpd/interfaces.nix b/nixos/tests/odhcpd/interfaces.nix
index a66b540e2e00..ebde3ee3d7af 100644
--- a/nixos/tests/odhcpd/interfaces.nix
+++ b/nixos/tests/odhcpd/interfaces.nix
@@ -133,7 +133,7 @@ in
 
     def make_br0(prefix):
         router.succeed(
-            "ip link add br0 type bridge",
+            "ip link add br0 address 02:00:00:00:00:01 type bridge",
             "ip link set eth1 master br0",
             "ip link set br0 up",
             f"ip -6 addr add {prefix}1/64 dev br0 valid_lft 86400 preferred_lft 86400",
