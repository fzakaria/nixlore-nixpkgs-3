From: "Brandon Elam Barker" <brandon.barker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Further improving clarity of doc
Date: Thu, 07 Jun 2018 18:07:15 +0000
Message-ID: <41640.patch.09c7befed125@nixpkgs.nixlore.dev>
In-Reply-To: <41640@nixpkgs.nixlore.dev>
References: <41640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41640/commits/09c7befed12563514bb886359f153a41522cd5f3
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 05be4ef2f212..0ee105e4c6f1 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -133,10 +133,10 @@ in
           will set up automatically for each build. This prevents impurities
           in builds by disallowing access to dependencies outside of the Nix 
           store by using network and mount namespaces in a chroot environment. 
-          This isn't enabled by default for possible performance penalties
-          resulting form running in an isolated network and mount namespace. 
-          It doesn't affect derivation hashes, so changing this option will 
-          not trigger a rebuild of packages.
+          This isn't enabled by default for possible performance impacts due to 
+          the initial setup time of a sandbox for each build. It doesn't affect 
+          derivation hashes, so changing this option will not trigger a rebuild
+          of packages.
         ";
       };
 
