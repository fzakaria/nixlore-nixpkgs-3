From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ceph: Clarify comments in tests and add source reference for the bootstraping method
Date: Sat, 09 Nov 2019 12:20:31 +0000
Message-ID: <73109.patch.4aae620864c0@nixpkgs.nixlore.dev>
In-Reply-To: <73109@nixpkgs.nixlore.dev>
References: <73109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73109/commits/4aae620864c0fe5e06d6514c9a4b4e98361aa9bf
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ceph-multi-node.nix  | 10 +++++++++-
 nixos/tests/ceph-single-node.nix | 10 +++++++++-
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/ceph-multi-node.nix b/nixos/tests/ceph-multi-node.nix
index 6698aac3f271..b13bd1cbf8dc 100644
--- a/nixos/tests/ceph-multi-node.nix
+++ b/nixos/tests/ceph-multi-node.nix
@@ -50,7 +50,11 @@ let
 
     services.ceph = cephConfig;
 
-    # So that we don't have to battle systemd when bootstraping
+    # This is only set to stop systemd from trying to start the daemons before 
+    # any of them are initialized. This is purely cosmetic and is used to 
+    # minimize the noise generated in the testlog. (Each daemon sends several 
+    # error messages if you try to start them before they are initialized, 
+    # which clutters the testlog but are otherwise completely harmless.)
     systemd.targets.ceph.wantedBy = lib.mkForce [];
   };
 
@@ -107,6 +111,10 @@ let
     };
   }; };
 
+  # Following deployment is based on the manual deployment described here:
+  # https://docs.ceph.com/docs/master/install/manual-deployment/
+  # For other ways to deploy a ceph cluster, look at the documentation at
+  # https://docs.ceph.com/docs/master/
   testscript = { ... }: ''
     startAll;
 
diff --git a/nixos/tests/ceph-single-node.nix b/nixos/tests/ceph-single-node.nix
index 10b77cff5a31..1422b93fdae1 100644
--- a/nixos/tests/ceph-single-node.nix
+++ b/nixos/tests/ceph-single-node.nix
@@ -47,7 +47,11 @@ let
 
     services.ceph = cephConfig;
 
-    # So that we don't have to battle systemd when bootstraping
+    # This is only set to stop systemd from trying to start the daemons before 
+    # any of them are initialized. This is purely cosmetic and is used to 
+    # minimize the noise generated in the testlog. (Each daemon sends several 
+    # error messages if you try to start them before they are initialized, 
+    # which clutters the testlog but are otherwise completely harmless.)
     systemd.targets.ceph.wantedBy = lib.mkForce [];
   };
 
@@ -72,6 +76,10 @@ let
     };
   }; };
 
+  # Following deployment is based on the manual deployment described here:
+  # https://docs.ceph.com/docs/master/install/manual-deployment/
+  # For other ways to deploy a ceph cluster, look at the documentation at
+  # https://docs.ceph.com/docs/master/
   testscript = { ... }: ''
     startAll;
 
