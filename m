From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Sort the container tests into two subtests
Date: Sun, 21 Feb 2016 17:42:18 +0000
Message-ID: <13181.patch.272eec10b92c@nixpkgs.nixlore.dev>
In-Reply-To: <13181@nixpkgs.nixlore.dev>
References: <13181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13181/commits/272eec10b92cfcacbf61d3a1c0393beb4a58ab74
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers.nix | 158 +++++++++++++++++++------------------
 1 file changed, 82 insertions(+), 76 deletions(-)

diff --git a/nixos/tests/containers.nix b/nixos/tests/containers.nix
index ce36a7e0588f..905f8f0d6a3f 100644
--- a/nixos/tests/containers.nix
+++ b/nixos/tests/containers.nix
@@ -29,91 +29,97 @@ import ./make-test.nix ({ pkgs, ...} : {
 
   testScript =
     ''
-      $machine->succeed("nixos-container list") =~ /webserver/ or die;
-
-      # Start the webserver container.
-      $machine->succeed("nixos-container start webserver");
-
-      # Since "start" returns after the container has reached
-      # multi-user.target, we should now be able to access it.
-      my $ip = $machine->succeed("nixos-container show-ip webserver");
-      chomp $ip;
-      #$machine->succeed("ping -c1 $ip"); # FIXME
-      $machine->succeed("curl --fail http://$ip/ > /dev/null");
-
-      # Stop the container.
-      $machine->succeed("nixos-container stop webserver");
-      $machine->fail("curl --fail --connect-timeout 2 http://$ip/ > /dev/null");
-
-      # Make sure we have a NixOS tree (required by ‘nixos-container create’).
-      $machine->succeed("PAGER=cat nix-env -qa -A nixos.hello >&2");
-
-      # Create some containers imperatively.
-      my $id1 = $machine->succeed("nixos-container create foo --ensure-unique-name");
-      chomp $id1;
-      $machine->log("created container $id1");
-
-      my $id2 = $machine->succeed("nixos-container create foo --ensure-unique-name");
-      chomp $id2;
-      $machine->log("created container $id2");
-
-      die if $id1 eq $id2;
-
-      # Put the root of $id2 into a bind mount.
-      $machine->succeed(
-        "mv /var/lib/containers/$id2 /id2-bindmount",
-        "mount --bind /id2-bindmount /var/lib/containers/$id1"
-      );
-
-      my $ip1 = $machine->succeed("nixos-container show-ip $id1");
-      chomp $ip1;
-      my $ip2 = $machine->succeed("nixos-container show-ip $id2");
-      chomp $ip2;
-      die if $ip1 eq $ip2;
-
-      # Create a directory and a file we can later check if it still exists
-      # after destruction of the container.
-      $machine->succeed(
-        "mkdir /nested-bindmount",
-        "echo important data > /nested-bindmount/dummy",
-      );
-
-      # Create a directory with a dummy file and bind-mount it into both
-      # containers.
-      foreach ($id1, $id2) {
-        my $importantPath = "/var/lib/containers/$_/very/important/data";
+      $machine->waitForUnit("network.target");
+
+      subtest "container webserver", sub {
+        $machine->succeed("nixos-container list") =~ /webserver/ or die;
+
+        # Start the webserver container.
+        $machine->succeed("nixos-container start webserver");
+
+        # Since "start" returns after the container has reached
+        # multi-user.target, we should now be able to access it.
+        my $ip = $machine->succeed("nixos-container show-ip webserver");
+        chomp $ip;
+        #$machine->succeed("ping -c1 $ip"); # FIXME
+        $machine->succeed("curl --fail http://$ip/ > /dev/null");
+
+        # Stop the container.
+        $machine->succeed("nixos-container stop webserver");
+        $machine->fail("curl --fail --connect-timeout 2 http://$ip/ > /dev/null");
+
+        # Destroying a declarative container should fail.
+        $machine->fail("nixos-container destroy webserver");
+      };
+
+      subtest "imperative containers", sub {
+        # Make sure we have a NixOS tree (required by ‘nixos-container create’).
+        $machine->succeed("PAGER=cat nix-env -qa -A nixos.hello >&2");
+
+        # Create some containers imperatively.
+        my $id1 = $machine->succeed("nixos-container create foo --ensure-unique-name");
+        chomp $id1;
+        $machine->log("created container $id1");
+
+        my $id2 = $machine->succeed("nixos-container create foo --ensure-unique-name");
+        chomp $id2;
+        $machine->log("created container $id2");
+
+        die if $id1 eq $id2;
+
+        # Put the root of $id2 into a bind mount.
+        $machine->succeed(
+          "mv /var/lib/containers/$id2 /id2-bindmount",
+          "mount --bind /id2-bindmount /var/lib/containers/$id1"
+        );
+
+        my $ip1 = $machine->succeed("nixos-container show-ip $id1");
+        chomp $ip1;
+        my $ip2 = $machine->succeed("nixos-container show-ip $id2");
+        chomp $ip2;
+        die if $ip1 eq $ip2;
+
+        # Create a directory and a file we can later check if it still exists
+        # after destruction of the container.
         $machine->succeed(
-          "mkdir -p $importantPath",
-          "mount --bind /nested-bindmount $importantPath"
+          "mkdir /nested-bindmount",
+          "echo important data > /nested-bindmount/dummy",
         );
-      }
 
-      # Start one of them.
-      $machine->succeed("nixos-container start $id1");
+        # Create a directory with a dummy file and bind-mount it into both
+        # containers.
+        foreach ($id1, $id2) {
+          my $importantPath = "/var/lib/containers/$_/very/important/data";
+          $machine->succeed(
+            "mkdir -p $importantPath",
+            "mount --bind /nested-bindmount $importantPath"
+          );
+        }
 
-      # Execute commands via the root shell.
-      $machine->succeed("nixos-container run $id1 -- uname") =~ /Linux/ or die;
+        # Start one of them.
+        $machine->succeed("nixos-container start $id1");
 
-      # Stop and start (regression test for #4989)
-      $machine->succeed("nixos-container stop $id1");
-      $machine->succeed("nixos-container start $id1");
+        # Execute commands via the root shell.
+        $machine->succeed("nixos-container run $id1 -- uname") =~ /Linux/ or die;
 
-      # Execute commands via the root shell.
-      $machine->succeed("nixos-container run $id1 -- uname") =~ /Linux/ or die;
+        # Stop and start (regression test for #4989)
+        $machine->succeed("nixos-container stop $id1");
+        $machine->succeed("nixos-container start $id1");
 
-      # Destroy the containers.
-      $machine->succeed("nixos-container destroy $id1");
-      $machine->succeed("nixos-container destroy $id2");
+        # Execute commands via the root shell.
+        $machine->succeed("nixos-container run $id1 -- uname") =~ /Linux/ or die;
 
-      $machine->succeed(
-        # Check whether destruction of any container has killed important data
-        "grep -qF 'important data' /nested-bindmount/dummy",
-        # Ensure that the container path is gone
-        "test ! -e /var/lib/containers/$id1"
-      );
+        # Destroy the containers.
+        $machine->succeed("nixos-container destroy $id1");
+        $machine->succeed("nixos-container destroy $id2");
 
-      # Destroying a declarative container should fail.
-      $machine->fail("nixos-container destroy webserver");
+        $machine->succeed(
+          # Check whether destruction of any container has killed important data
+          "grep -qF 'important data' /nested-bindmount/dummy",
+          # Ensure that the container path is gone
+          "test ! -e /var/lib/containers/$id1"
+        );
+      };
     '';
 
 })
