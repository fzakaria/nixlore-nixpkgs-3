From: "Graham Christensen" <graham.christensen@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] Generate dynamic SSH keys for the linuxkit builder, don't reuse unsafe ones
Date: Thu, 21 Sep 2017 06:10:33 +0000
Message-ID: <29628.patch.ab60729130c3@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628/commits/ab60729130c367e83253032332ab356d29a52fe7
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vm/linuxkit-builder/default-key           | 27 ---------
 .../vm/linuxkit-builder/default-key.pub       |  1 -
 .../vm/linuxkit-builder/default.nix           | 57 +++++++++++++++----
 3 files changed, 46 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/build-support/vm/linuxkit-builder/default-key
 delete mode 100644 pkgs/build-support/vm/linuxkit-builder/default-key.pub

diff --git a/pkgs/build-support/vm/linuxkit-builder/default-key b/pkgs/build-support/vm/linuxkit-builder/default-key
deleted file mode 100644
index e9e6a6ad5262..000000000000
--- a/pkgs/build-support/vm/linuxkit-builder/default-key
+++ /dev/null
@@ -1,27 +0,0 @@
------BEGIN RSA PRIVATE KEY-----
-MIIEowIBAAKCAQEAotCBDle5y4y2i7bu3kQCWDHthHqkvdCg6Mztys7kXL85Wfwy
-ZBR7iyND7rZVow6vyNi+4u+o5uw5KVbilvZNgrBTmJTOfza4OGLRIBQO8zkiNVq8
-vIyE72rherARVWDWjfR+gGvNHpwffsrCrFN72po0HLOVEsVP4NT48ZoBTAajXkO9
-oRlECXiIfj2ihtztq+tVRXv11+xk3vsHawM+4OVza84TFfVnRlZXWp77Zx7s+lGd
-bPv7as5xJzCs5tj9lwjXVOHmnwbHyb51U+BcUeK6UUZI+XlXq+T6LgNN77gG+2ce
-aIHWHwXjUCxsrTBG81HzMCgqKfYtqx+KinfpeQIDAQABAoIBAH5f4tx0IUWqegKm
-QnCJT1yPnHHJFFg1OMCaWDSkNEL9NpHvHFnsQBy2icMfCgefnbgC7N+O8IYVcyTw
-SL6ufWlkXe7ACixaF9HEedgxWY1WmoPZY0fitkhzqIKnaTzhBoh27z3U7wjEW/n5
-ffNudWMvcCWbCqngN2knRfeZ90m/W9t4EeBcYu7/8UhUtWQUYNbD7v98VgMa0PxU
-0V15dCxH9FxSYKV/U2HCbCedJdTlv3etUEaqiJ/F6urLeKhQhITsr5umJrYJ3g78
-+K5fMoDLpkBEGwve0cdeXJrW5gi38nb7sSqts3C9N0kFjKn/UGoyGL4X4K6rhdHe
-Unwac5ECgYEA2A++jyt4siK41RF7FKxfxiXlU9tV2NBQ5VxsKP0Zdo+Z+VAR4mPV
-G+ml6hDgA7AOCh5CeTqD3iKqOT1/Cwbrg2QmLoqwQ5VNvRlBiv8Z7tPz6epfJu4O
-FvSvXYVQuyJUXatddWwvs55/An1VkCDob33kVSRmADArh7A+bv17h60CgYEAwOkN
-/TvtioL8B4wc2rJBQzoWtGUGKhOtIbKhPTh/sYLuGaDTrBQ+4LEpR1PVrV6GkfWg
-IkzLm5Jby1PK+Aca5ErdSCsjBo4uZmSaKoZBbvyTabapZbZRyO9zy0jOG2mRrtgA
-PQp6X9OJBFT7QiWlsPjrs+qXRyBgAF9Wi4mekn0CgYBfFtbMFdrBs2xbQZ1EpPRl
-tYnvVQm8KTphJ0Lm6zVIq7ydL/MfCsbgyPzfPdwJY3NaWqTwy6L7oY//LyR5iusd
-4Xa4ZwtaQxx6i+H/tXQJWzjvCtojvQNwcPG5HBJCucIdk2zHX/zCdY/6XYTJsOH7
-J5HVMva9QHX3+sYPfPnf5QKBgEIipA0hMnq+FTFxM6M2YXFuxMHrsIVUYZKf7u9S
-I1T0EjTvEiJ4fmYB1qkBcMwTEAeSMegQc+1N6/J1M6x8oxeJIvvO7h8dN4MbEk9p
-35zxMoiXetPIAZnlnckfmKmFM9DBdLN4mCOqHdtCVzGCPp/Bdu0ji+Fyk/cMuFr2
-P0rxAoGBAJYwGoI+9AxCYozWEMZ86jhCYrac/g7bq65xUvGYHLJHf7FiBjr0wZhr
-Mwx1NWgKTFvJAXaIX3u87wZLjiqUMGn1bgN1IrVLGCuJJsk5uSrQh9wX3Us7ZYOt
-iOj44BPUvtKMlAwz3wXBp3X+fqrtg0yHGN7R1PM7gdoAlOf41agb
------END RSA PRIVATE KEY-----
diff --git a/pkgs/build-support/vm/linuxkit-builder/default-key.pub b/pkgs/build-support/vm/linuxkit-builder/default-key.pub
deleted file mode 100644
index 5b205d3fd251..000000000000
--- a/pkgs/build-support/vm/linuxkit-builder/default-key.pub
+++ /dev/null
@@ -1 +0,0 @@
-ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCi0IEOV7nLjLaLtu7eRAJYMe2EeqS90KDozO3KzuRcvzlZ/DJkFHuLI0PutlWjDq/I2L7i76jm7DkpVuKW9k2CsFOYlM5/Nrg4YtEgFA7zOSI1Wry8jITvauF6sBFVYNaN9H6Aa80enB9+ysKsU3vamjQcs5USxU/g1PjxmgFMBqNeQ72hGUQJeIh+PaKG3O2r61VFe/XX7GTe+wdrAz7g5XNrzhMV9WdGVldanvtnHuz6UZ1s+/tqznEnMKzm2P2XCNdU4eafBsfJvnVT4FxR4rpRRkj5eVer5PouA03vuAb7Zx5ogdYfBeNQLGytMEbzUfMwKCop9i2rH4qKd+l5
diff --git a/pkgs/build-support/vm/linuxkit-builder/default.nix b/pkgs/build-support/vm/linuxkit-builder/default.nix
index 7b9fa3241ffe..33fae867bda6 100644
--- a/pkgs/build-support/vm/linuxkit-builder/default.nix
+++ b/pkgs/build-support/vm/linuxkit-builder/default.nix
@@ -28,8 +28,6 @@
 , linuxkitKernel ? import ./kernel.nix { pkgs = forceSystem "x86_64-linux" "x86_64"; }
 , storeDir ? builtins.storeDir
 
-, authorizedKeys ? ./default-key.pub
-, privateKey ? ./default-key
 , hostPort ? "24083"
 }:
 
@@ -131,6 +129,7 @@ stage2Init = let
 
     file_group = writeText "group" ''
       nixbld:x:30000:nixbld1
+      root:x:0:root
     '';
 
     file_bashrc = writeText "bashrc" ''
@@ -234,7 +233,10 @@ stage2Init = let
     cat ${file_passwd} > /etc/passwd
     cat ${file_group} > /etc/group
 
-    mkdir -p /etc/ssh /root/.ssh /var/db /var/empty
+    mkdir -p /etc/ssh /root /var/db /var/empty
+    chown root:root /root
+    chmod 0700 /root
+
     cat ${file_bashrc} > /root/.bashrc
     . /root/.bashrc
 
@@ -250,10 +252,33 @@ stage2Init = let
     route add default gw 192.168.65.1 eth0
     echo 'nameserver 192.168.65.1' > /etc/resolv.conf
 
-    ${pkgsLinux.openssh}/bin/ssh-keygen -A
+    mkdir -p /mnt
+    mknod /dev/sr0 b 11 0
+    ${pkgsLinux.busybox}/bin/mount /dev/sr0 /mnt
+
+    if [ ! -f /mnt/config ]; then
+      echo "FAIL FAIL FAIL"
+      echo "You must pass an SSH key data file via via a CDROM (ie: -data on linuxkit)"
+      exit 1
+    fi
+
+    mkdir /extract-ssh-keys
+    (
+      rm -rf /root/.ssh
+      mkdir -p /root/.ssh
+      chmod 0700 /root/.ssh
 
-    cp ${authorizedKeys} /root/.ssh/authorized_keys
-    chmod 0644 /root/.ssh/authorized_keys
+      cd /extract-ssh-keys
+      tar -xf /mnt/config
+      chmod 0600 ./*
+      chmod 0644 ./*.pub
+
+      mv client.pub /root/.ssh/authorized_keys
+      chmod 0600 /root/.ssh/authorized_keys
+      chown root:root /root/.ssh/authorized_keys
+      mv ssh_host_* /etc/ssh/
+    )
+    rm -rf /extract-ssh-keys
 
     mkdir -p /port
     mount -v -t 9p -o trans=virtio,dfltuid=1001,dfltgid=50,version=9p2000 port /port
@@ -319,11 +344,20 @@ stage2Init = let
     ln -fs ${initrd}/initrd $DIR/nix-initrd.img
     echo -n "console=ttyS0 panic=1 command=${stage2Init} loglevel=7 debug" > $DIR/nix-cmdline
 
-    [ ! -f $DIR/key ] && {
-      cp '${privateKey}' $DIR/key
-      chmod 0400 $DIR/key
-    }
-    echo "root@localhost x86_64-linux $DIR/key $CPUS 1 $FEATURES" > $DIR/remote-systems
+    if [ ! -d $DIR/keys ]; then
+      mkdir -p $DIR/keys
+      (
+        cd $DIR/keys
+        ssh-keygen -C "Nix LinuxKit Builder, Client" -N "" -f client
+        ssh-keygen -C "Nix LinuxKit Builder, Server" -f ssh_host_ecdsa_key -N "" -t ecdsa
+
+        tar -cf server-config.tar client.pub ssh_host_ecdsa_key.pub ssh_host_ecdsa_key
+
+        echo -n '[localhost]:${hostPort} ' > known_host
+        cat ssh_host_ecdsa_key.pub >> known_host
+      )
+    fi
+    echo "nix-linuxkit x86_64-linux $DIR/keys/client $CPUS 1 $FEATURES" > $DIR/remote-systems
 
     cat <<EOF > $DIR/root-init.sh
     #!/usr/bin/env bash
@@ -352,6 +386,7 @@ stage2Init = let
       -networking vpnkit \
       -ip ${containerIp} \
       -disk $DIR/nix-disk,size=$SIZE \
+      -data $DIR/keys/server-config.tar \
       -cpus $CPUS \
       -mem $MEM \
       $DIR/nix
