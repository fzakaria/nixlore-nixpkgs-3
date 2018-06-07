From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc update
Date: Thu, 07 Jun 2018 18:07:13 +0000
Message-ID: <41640.patch.ecf8dfcc51c5@nixpkgs.nixlore.dev>
In-Reply-To: <41640@nixpkgs.nixlore.dev>
References: <41640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41640/commits/ecf8dfcc51c5f637d94b609fcdfd764a5137d15d
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was put together based on feedback from LnL on IRC.
---
 nixos/modules/services/misc/nix-daemon.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 429ce09ea68f..cc563f525603 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -133,8 +133,9 @@ in
           will set up automatically for each build.  This prevents
           impurities in builds by disallowing access to dependencies
           outside of the Nix store. This isn't enabled by default for
-          performance. It doesn't affect derivation hashes, so changing
-          this option will not trigger a rebuild of packages.
+          performance (in addition to using chroot, it is also isolated
+          in a Network and Mount namespace). It doesn't affect derivation
+          hashes, so changing this option will not trigger a rebuild of packages.
         ";
       };
 
