From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/42] Firewall: address families (incorrect firewall code)
Date: Wed, 02 Aug 2017 15:53:59 +0000
Message-ID: <27875.patch.b2d77401d4be@nixpkgs.nixlore.dev>
In-Reply-To: <27875@nixpkgs.nixlore.dev>
References: <27875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27875/commits/b2d77401d4be7a057973aaac9e34ae7616895628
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
