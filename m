From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/firewall: Disable it by default for >= 16.03
Date: Fri, 12 Feb 2016 17:15:12 +0000
Message-ID: <12957.patch.eedd4978e7be@nixpkgs.nixlore.dev>
In-Reply-To: <12957@nixpkgs.nixlore.dev>
References: <12957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12957/commits/eedd4978e7be364ba0695ab440e85fbbd013e70d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for disabling the "firewall" (let's call it just netfilter,
shall we?) is that we already have a way to declaratively specify which
services we want to run.

So we really should *only* run the services that we care for and not
introduce additional attack vectors by adding netfilter modules to the
kernel (especially the conntrack modules had security flaws in the
past).

We should also better focus on making the service modules more
configurable and by default listen to only the ports that are
*necessary* to run the service.

As with everything else, the NixOS configuration ultimately should
represent the stuff the user *wants* to have and *only* that.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/networking/firewall.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index e11fe072be65..52c8bbeec87d 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -232,7 +232,7 @@ in
 
     networking.firewall.enable = mkOption {
       type = types.bool;
-      default = true;
+      default = versionOlder config.system.stateVersion "16.03";
       description =
         ''
           Whether to enable the firewall.  This is a simple stateful
