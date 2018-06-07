From: "Brandon Elam Barker" <brandon.barker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Improving clarity of doc
Date: Thu, 07 Jun 2018 18:07:14 +0000
Message-ID: <41640.patch.9169b8bc0d6d@nixpkgs.nixlore.dev>
In-Reply-To: <41640@nixpkgs.nixlore.dev>
References: <41640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41640/commits/9169b8bc0d6d1e4b8d5132f20873912f0fd8f788
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index cc563f525603..05be4ef2f212 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -130,12 +130,13 @@ in
         default = false;
         description = "
           If set, Nix will perform builds in a sandboxed environment that it
-          will set up automatically for each build.  This prevents
-          impurities in builds by disallowing access to dependencies
-          outside of the Nix store. This isn't enabled by default for
-          performance (in addition to using chroot, it is also isolated
-          in a Network and Mount namespace). It doesn't affect derivation
-          hashes, so changing this option will not trigger a rebuild of packages.
+          will set up automatically for each build. This prevents impurities
+          in builds by disallowing access to dependencies outside of the Nix 
+          store by using network and mount namespaces in a chroot environment. 
+          This isn't enabled by default for possible performance penalties
+          resulting form running in an isolated network and mount namespace. 
+          It doesn't affect derivation hashes, so changing this option will 
+          not trigger a rebuild of packages.
         ";
       };
 
