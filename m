From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] manual: rename users.extraUsers to users.users
Date: Fri, 29 Jun 2018 23:10:59 +0000
Message-ID: <42792.patch.3a5f893de260@nixpkgs.nixlore.dev>
In-Reply-To: <42792@nixpkgs.nixlore.dev>
References: <42792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42792/commits/3a5f893de260251c50d106e8139eaa7abc34dd5c
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is called like this since 14321ae, but
docs were still using the old option in some cases.

Reported-By: Cedric Shahabi <cedric.shahabi@gmail.com>
(cherry picked from commit 6cabce9abd916f219c1c003719f2e8ba547654c3)
---
 nixos/doc/manual/administration/imperative-containers.xml      | 2 +-
 nixos/doc/manual/configuration/network-manager.xml             | 2 +-
 nixos/doc/manual/configuration/ssh.xml                         | 2 +-
 nixos/doc/manual/installation/changing-config.xml              | 2 +-
 nixos/doc/manual/installation/installing-from-other-distro.xml | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/administration/imperative-containers.xml b/nixos/doc/manual/administration/imperative-containers.xml
index d3ca8de0f5b6..a2dc9fdc0783 100644
--- a/nixos/doc/manual/administration/imperative-containers.xml
+++ b/nixos/doc/manual/administration/imperative-containers.xml
@@ -27,7 +27,7 @@
 <screen>
 # nixos-container create foo --config '
   services.openssh.enable = true;
-  users.extraUsers.root.openssh.authorizedKeys.keys = ["ssh-dss AAAAB3N…"];
+  users.users.root.openssh.authorizedKeys.keys = ["ssh-dss AAAAB3N…"];
 '
 </screen>
  </para>
diff --git a/nixos/doc/manual/configuration/network-manager.xml b/nixos/doc/manual/configuration/network-manager.xml
index 886119082139..0c5216006185 100644
--- a/nixos/doc/manual/configuration/network-manager.xml
+++ b/nixos/doc/manual/configuration/network-manager.xml
@@ -19,7 +19,7 @@ networking.networkmanager.enable = true;
   All users that should have permission to change network settings must belong
   to the <code>networkmanager</code> group:
 <programlisting>
-users.extraUsers.youruser.extraGroups = [ "networkmanager" ];
+users.users.youruser.extraGroups = [ "networkmanager" ];
 </programlisting>
  </para>
 
diff --git a/nixos/doc/manual/configuration/ssh.xml b/nixos/doc/manual/configuration/ssh.xml
index 783368f6fddd..8b359c517223 100644
--- a/nixos/doc/manual/configuration/ssh.xml
+++ b/nixos/doc/manual/configuration/ssh.xml
@@ -20,7 +20,7 @@ services.openssh.enable = true;
   follows:
 <!-- FIXME: this might not work if the user is unmanaged. -->
 <programlisting>
-users.extraUsers.alice.openssh.authorizedKeys.keys =
+users.users.alice.openssh.authorizedKeys.keys =
   [ "ssh-dss AAAAB3NzaC1kc3MAAACBAPIkGWVEt4..." ];
 </programlisting>
  </para>
diff --git a/nixos/doc/manual/installation/changing-config.xml b/nixos/doc/manual/installation/changing-config.xml
index 5d0afa8e2096..74f8e6d2b945 100644
--- a/nixos/doc/manual/installation/changing-config.xml
+++ b/nixos/doc/manual/installation/changing-config.xml
@@ -66,7 +66,7 @@ $ ./result/bin/run-*-vm
   <literal>mutableUsers = false</literal>. Another way is to temporarily add
   the following to your configuration:
 <screen>
-users.extraUsers.your-user.initialPassword = "test"  
+users.users.your-user.initialPassword = "test"  
 </screen>
   <emphasis>Important:</emphasis> delete the $hostname.qcow2 file if you have
   started the virtual machine at least once without the right users, otherwise
diff --git a/nixos/doc/manual/installation/installing-from-other-distro.xml b/nixos/doc/manual/installation/installing-from-other-distro.xml
index e3889eb46a85..37b6f8ba40a3 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.xml
+++ b/nixos/doc/manual/installation/installing-from-other-distro.xml
@@ -210,7 +210,7 @@ $ sudo groupdel nixbld</screen>
     or to lock the account with <literal>sudo passwd -l root</literal> if you
     use <literal>sudo</literal>)
    </para>
-<programlisting>users.extraUsers.root.initialHashedPassword = "";</programlisting>
+<programlisting>users.users.root.initialHashedPassword = "";</programlisting>
   </listitem>
   <listitem>
    <para>
