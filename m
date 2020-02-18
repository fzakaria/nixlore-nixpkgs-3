From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release-small: migrate constituents list to strings
Date: Tue, 18 Feb 2020 17:00:15 +0000
Message-ID: <80454.patch.9bf3de0b4e74@nixpkgs.nixlore.dev>
In-Reply-To: <80454@nixpkgs.nixlore.dev>
References: <80454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80454/commits/9bf3de0b4e74f424833b12420bcb212a2e03793b
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of a few days ago hydra has a different GC configuration that leads
to eval failures when the tested job has a direct dependency on all the
tests. This is an attempt at migrating the old list of jobs to the new
format while keeping the logic and the tests the same.
---
 nixos/release-small.nix | 32 +++++++++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 84af457801a1..37e330636641 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -90,11 +90,33 @@ in rec {
       maintainers = [ lib.maintainers.eelco ];
     };
     constituents =
-      let all = x: map (system: x.${system}) supportedSystems; in
-      [ nixpkgs.tarball
-        (all nixpkgs.jdk)
-      ]
-      ++ lib.collect lib.isDerivation nixos;
+      let all = x: map (system: x + ".${system}") supportedSystems; in
+      lib.flatten [
+        "nixpkgs.tarball"
+        (all "nixpkgs.jdk")
+        "nixos.channel"
+        "nixos.manual"
+        (all "nixos.iso_minimal")
+        (all "nixos.dummy")
+        (all "nixos.tests.containers-imperative")
+        (all "nixos.tests.containers-ipv4")
+        (all "nixos.tests.containers-ipv6")
+        (all "nixos.tests.firewall")
+        (all "nixos.tests.ipv6")
+        (all "nixos.tests.login")
+        (all "nixos.tests.misc")
+        (all "nixos.tests.nat")
+        (all "nixos.tests.nfs3")
+        (all "nixos.tests.openssh")
+        (all "nixos.tests.php-pcre")
+        (all "nixos.tests.predictable-interface-names")
+        (all "nixos.tests.proxy")
+        (all "nixos.tests.simple")
+        (all "nixos.tests.installer.lvm")
+        (all "nixos.tests.installer.separateBoot")
+        (all "nixos.tests.installer.simple")
+        (all "nixos.tests.boot.biosCdrom")
+      ];
   });
 
 }
