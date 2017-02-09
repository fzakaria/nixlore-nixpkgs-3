From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] Firewall: address families (incorrect firewall code)
Date: Thu, 09 Feb 2017 09:59:15 +0000
Message-ID: <22586.patch.b2d77401d4be@nixpkgs.nixlore.dev>
In-Reply-To: <22586@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586/commits/b2d77401d4be7a057973aaac9e34ae7616895628
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firewall.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index cd52239b460a..83c0a08c7ef0 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -205,7 +205,7 @@ let
     ${concatMapStrings (allowed:
         concatMapStrings (addressFamily:
         concatMapStrings (protocol:
-          (if addressFamily == "IPv4" then "iptables -w -A nixos-fw "
+          (if addressFamily == "ipv4" then "iptables -w -A nixos-fw "
            else "ip6tables -w -A nixos-fw ")
           + (lib.optionalString (allowed.sourceAddress != null) (" --source " + allowed.sourceAddress))
           + (lib.optionalString (allowed.destAddress != null) (" --dest " + allowed.destAddress))
