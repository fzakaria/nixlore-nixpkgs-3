From: "Yorick" <yorickvanpelt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wireguard: Apply suggestions from code review
Date: Sun, 05 May 2019 11:47:55 +0000
Message-ID: <60983.patch.8c9b9e7edd18@nixpkgs.nixlore.dev>
In-Reply-To: <60983@nixpkgs.nixlore.dev>
References: <60983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60983/commits/8c9b9e7edd182cc87ed1f1d6b9dd488682d96a84
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wireguard.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 444bb1c88ceb..5afe442a66b7 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -119,7 +119,7 @@ let
         example = "container";
         description = ''
           Advanced: move the created wireguard interface into a network namespace,
-          as described in the first part of https://www.wireguard.com/netns/ .
+          as described in the first part of https://www.wireguard.com/netns/.
           This allows you to use <command>ip netns exec $namespace COMMAND</command> to execute
           COMMAND in a network namespace with only this interface available, routing
           all traffic over the wireguard tunnel.
@@ -270,7 +270,7 @@ let
           ${values.preSetup}
 
           ip link add dev ${name} type wireguard
-          ${lib.optionalString (!isNull values.namespace) ''
+          ${lib.optionalString !(isNull values.namespace) ''
             ip netns add "${values.namespace}"
             ip link set ${name} netns "${values.namespace}"
           ''}
