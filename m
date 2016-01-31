From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] Fix the ping test by waiting for the container to start
Date: Sun, 31 Jan 2016 21:26:42 +0000
Message-ID: <12736.patch.aefaac82089c@nixpkgs.nixlore.dev>
In-Reply-To: <12736@nixpkgs.nixlore.dev>
References: <12736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12736/commits/aefaac82089c8770cc0357acf5719126c78092ff
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the ping was executed, the container might not have finished starting. Or
the host-side of the container wasn't finished with config. Waiting for
2 seconds in between fixes this.
---
 nixos/tests/containers.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/containers.nix b/nixos/tests/containers.nix
index ce36a7e0588f..108feba0891a 100644
--- a/nixos/tests/containers.nix
+++ b/nixos/tests/containers.nix
@@ -34,11 +34,14 @@ import ./make-test.nix ({ pkgs, ...} : {
       # Start the webserver container.
       $machine->succeed("nixos-container start webserver");
 
+      # wait two seconds for the container to start and the network to be up
+      sleep 2;
+
       # Since "start" returns after the container has reached
       # multi-user.target, we should now be able to access it.
       my $ip = $machine->succeed("nixos-container show-ip webserver");
       chomp $ip;
-      #$machine->succeed("ping -c1 $ip"); # FIXME
+      $machine->succeed("ping -n -c1 $ip");
       $machine->succeed("curl --fail http://$ip/ > /dev/null");
 
       # Stop the container.
