From: "Graham Christensen" <graham.christensen@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] Make the docs match the current code
Date: Thu, 21 Sep 2017 06:10:34 +0000
Message-ID: <29628.patch.d345e556fb01@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628/commits/d345e556fb01494f258bc952846c87052ba9e223
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vm/linuxkit-builder/default.nix           | 75 ++++++++++++-------
 .../vm/linuxkit-builder/example.nix           |  5 ++
 2 files changed, 51 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/build-support/vm/linuxkit-builder/example.nix

diff --git a/pkgs/build-support/vm/linuxkit-builder/default.nix b/pkgs/build-support/vm/linuxkit-builder/default.nix
index 33fae867bda6..c71ef950667a 100644
--- a/pkgs/build-support/vm/linuxkit-builder/default.nix
+++ b/pkgs/build-support/vm/linuxkit-builder/default.nix
@@ -152,10 +152,8 @@ stage2Init = let
       Remote builder has started.
 
       If this is a fresh VM you need to run the following on the host:
-          sudo ~/.nixpkgs/linuxkit-builder/root-init.sh
+          ~/.nixpkgs/linuxkit-builder/finish-setup.sh
 
-      Then you can use the following to build x86_64-linux derivations:
-          sudo $(cat ~/.nixpkgs/linuxkit-builder/env) nix-build
 
       Exit this VM by running:
           kill $(cat ~/.nixpkgs/linuxkit-builder/nix-state/hyperkit.pid)
@@ -176,10 +174,10 @@ stage2Init = let
         # Run-time
         (writeScriptDir "2" ''
           #!/bin/sh
-          echo "I have no idea what I'm doing..."
+          echo "Entering run-time"
 
           cat /proc/uptime
-          echo "Running some services in ${service_targets} :)"
+          echo "Running services in ${service_targets}..."
           exec ${pkgsLinux.runit}/bin/runsvdir -P ${service_targets}
         '')
 
@@ -208,6 +206,21 @@ stage2Init = let
           #!/bin/sh
           exec ${pkgsLinux.go-vpnkit}/bin/vpnkit-forwarder
         '')
+
+        (writeRunitForegroundService "postboot-instructions" ''
+          #!/bin/sh
+
+          sleep 1
+          inst() {
+            echo
+            echo -e '\033[91;47m'
+            cat ${file_instructions}
+            echo -e '\033[0m'
+          }
+
+          inst
+          while read x; do inst; done
+        '')
       ];
     };
   in writeScript "vm-run-stage2" ''
@@ -292,11 +305,6 @@ stage2Init = let
     cat ${script_poweroff_f} > /etc/acpi/PWRF/00000080
     chmod +x /etc/acpi/PWRF/00000080
 
-    echo
-    echo -e '\033[91;47m'
-    cat ${file_instructions}
-    echo -en '\033[0m'
-
     rm -rf /etc/runit
     cp -r ${runit_targets} /etc/runit/
 
@@ -357,27 +365,36 @@ stage2Init = let
         cat ssh_host_ecdsa_key.pub >> known_host
       )
     fi
-    echo "nix-linuxkit x86_64-linux $DIR/keys/client $CPUS 1 $FEATURES" > $DIR/remote-systems
 
-    cat <<EOF > $DIR/root-init.sh
-    #!/usr/bin/env bash
-    if [[ \$EUID -ne 0 ]]; then
-      echo "This script should be executed as root." 1>&2
-      exit 1
-    fi
-    chown root $HOME/.nixpkgs/linuxkit-builder/key
-    ssh-keygen -R '[localhost]:${hostPort}'
-    ssh-keyscan -t ecdsa-sha2-nistp256 -p ${hostPort} localhost >> /var/root/.ssh/known_hosts
+    cp ${./example.nix} $DIR/example.nix
+
+
+    cat <<-EOF > $DIR/finish-setup.sh
+      #!/bin/sh
+      cat <<EOI
+      1. Add the following to /etc/nix/nix.conf:
+
+        nix-linuxkit x86_64-linux $DIR/keys/client $CPUS 1 $FEATURES
+
+      2. Add the following to /var/root/.ssh/config:
+
+        Host nix-linuxkit
+           HostName localhost
+           User root
+           Port 24083
+           IdentityFile $DIR/keys/client
+           StrictHostKeyChecking yes
+           UserKnownHostsFile $DIR/keys/known_host
+           IdentitiesOnly yes
+
+      3. Try it out!
+
+        nix-build $DIR/example.nix
+
+
     EOF
-    chmod +x $DIR/root-init.sh
-
-    ENV=$DIR/env
-    echo -n > $ENV
-    echo "NIX_REMOTE=" >> $ENV
-    echo "NIX_SSHOPTS=-p${hostPort}" >> $ENV
-    echo "NIX_BUILD_HOOK=build-remote.pl" >> $ENV
-    echo "NIX_REMOTE_SYSTEMS=$DIR/remote-systems" >> $ENV
-    echo "NIX_CURRENT_LOAD=$DIR/current-load" >> $ENV
+
+    chmod +x $DIR/finish-setup.sh
 
     PATH="${vpnkit}/bin:$PATH"
     exec ${linuxkit}/bin/linuxkit run \
diff --git a/pkgs/build-support/vm/linuxkit-builder/example.nix b/pkgs/build-support/vm/linuxkit-builder/example.nix
new file mode 100644
index 000000000000..377de98293ac
--- /dev/null
+++ b/pkgs/build-support/vm/linuxkit-builder/example.nix
@@ -0,0 +1,5 @@
+with (import <nixpkgs> { }).forceSystem "x86_64-linux" "x86_64";
+
+hello.overrideDerivation (x: {
+  name = "hello-${toString builtins.currentTime}";
+})
