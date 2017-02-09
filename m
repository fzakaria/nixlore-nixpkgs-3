From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] Replacing "if" by "optionalString"
Date: Thu, 09 Feb 2017 09:58:55 +0000
Message-ID: <22586.patch.2060825a303d@nixpkgs.nixlore.dev>
In-Reply-To: <22586@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586/commits/2060825a303d70f201f164cc76f50f282f5c3a1a
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firewall.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 4ee0e3644027..715d3532f8b2 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -183,11 +183,11 @@ let
         concatMapStrings (protocol:
           (if addressFamily == "IPv4" then "iptables -A nixos-fw "
            else "ip6tables -A nixos-fw ")
-          + (if allowed.sourceAddress != null then (" --source " + allowed.sourceAddress) else "")
-          + (if allowed.destAddress != null then (" --dest " + allowed.destAddress) else "")
-          + (if protocol != null then (" -p " + protocol) else "")
-          + (if allowed.dport != null then (" --dport " + toString allowed.dport) else "")
-          + (if allowed.sport != null then (" --sport " + toString allowed.sport) else "")
+          + (lib.optionalString (allowed.sourceAddress != null) (" --source " + allowed.sourceAddress))
+          + (lib.optionalString (allowed.destAddress != null) (" --dest " + allowed.destAddress))
+          + (lib.optionalString (protocol != null) (" -p " + protocol))
+          + (lib.optionalString (allowed.dport != null) (" --dport " + toString allowed.dport))
+          + (lib.optionalString (allowed.sport != null) (" --sport " + toString allowed.sport))
           + " -j nixos-fw-accept\n"
           ) (if allowed.protocols != null then allowed.protocols else [null])
         ) allowed.addressFamily
@@ -543,8 +543,8 @@ in
                 description = "Destination port of the packet. This might be either an integer port number, or the name of a protocol, such as \"http\" or \"ssh\".";
            };
            addressFamily = mkOption {
-                type = types.listOf (types.enum ["IPv4" "IPv6"]);
-                default = ["IPv4"];
+                type = types.listOf (types.enum ["ipv4" "ipv6"]);
+                default = ["ipv4"];
                 description = "The address family of the sourceAddress and destAddress parameters. If these addresses use a DNS lookup (despite recommendations), make sure the host has addresses in this family.";
            };
       };});
