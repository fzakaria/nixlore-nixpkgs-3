From: "Florian Jacob" <projects+git@florianjacob.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/container: Make images systemd-nspawn compatible out of the box by adding /etc/os-release to the image and putting init at the /sbin/init standard location.
Date: Thu, 22 Feb 2018 21:13:13 +0000
Message-ID: <35364.patch.ba45d51858b7@nixpkgs.nixlore.dev>
In-Reply-To: <35364@nixpkgs.nixlore.dev>
References: <35364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35364/commits/ba45d51858b7e88764011eec017782a7b4d7d97e
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml  | 20 ++++++++++++++++++++
 nixos/modules/profiles/docker-container.nix | 18 +++++++++++++++---
 2 files changed, 35 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 1f363ada7d7b..95e111480516 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -123,6 +123,15 @@
      <literal>users.users.yourusername.extraGroups = ["video"];</literal>).
     </para>
    </listitem>
+   <listitem>
+     <para>
+       The path of the init script in the docker image and the container tarballs changed from <filename>/init</filename> to <filename>/sbin/init</filename>.
+       This is one of the default search locations for <literal>lxc</literal> and <literal>systemd-nspawn</literal>
+       and removes the need for workarounds.
+       For docker, this should only affect you don't directly call another program
+       through <option>dockerTools.buildImage.config.Cmd</option>.
+     </para>
+   </listitem>
    <listitem>
     <para>
      Buildbot now supports Python 3 and its packages have been moved to
@@ -252,6 +261,17 @@
      <link xlink:href="https://www.freedesktop.org/software/systemd/man/os-release.html">the standard</link>.
     </para>
    </listitem>
+   <listitem>
+     <para>
+      Running NixOS container tarballs via systemd-nspawn is now supported out of the box, even on non-NixOS hosts:
+      <screen language="commands"># nix-build nixos/release.nix -A containerTarball.x86_64-linux
+# sudo mkdir -p /var/lib/machines/mynixos
+# sudo tar -C /var/lib/machines/mynixos -xf result/tarball/nixos-system-x86_64-linux.tar.xz
+# sudo systemd-nspawn --boot --machine mynixos</screen>
+      Alternatively to building a <literal>containerTarball</literal> yourself, you can download them from
+      <link xlink:href="https://hydra.nixos.org/search?query=containerTarball">hydra</link>.
+     </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
diff --git a/nixos/modules/profiles/docker-container.nix b/nixos/modules/profiles/docker-container.nix
index 7031d7d1d593..59ee90e48318 100644
--- a/nixos/modules/profiles/docker-container.nix
+++ b/nixos/modules/profiles/docker-container.nix
@@ -15,13 +15,22 @@ in {
 
   # Create the tarball
   system.build.tarball = pkgs.callPackage ../../lib/make-system-tarball.nix {
+
     contents = [];
+
     extraArgs = "--owner=0";
 
-    # Add init script to image
     storeContents = [
+      # Add init script to image
       { object = config.system.build.toplevel + "/init";
-        symlink = "/init";
+        # use /sbin/init instead of /init as it's the default location of lxc and systemd-nspawn
+        symlink = "/sbin/init";
+      }
+      # Add /etc/os-release from nix store upfront, so that it is there prior first boot.
+      # for docker, this is only informative and not required, but for lxc, which also
+      # imports this code, it is required when started with systemd-nspawn.
+      { object = config.environment.etc."os-release".source;
+        symlink = "/etc/os-release";
       }
     ] ++ (pkgs2storeContents [ pkgs.stdenv ]);
 
@@ -30,6 +39,9 @@ in {
   };
 
   boot.isContainer = true;
+  # TODO: /sbin/init handling could probably done through this,
+  # but this is not enough for /sbin/init to land in the image
+  # boot.loader.initScript.enable = true;
   boot.postBootCommands =
     ''
       # After booting, register the contents of the Nix store in the Nix
@@ -45,6 +57,6 @@ in {
 
   # Install new init script
   system.activationScripts.installInitScript = ''
-    ln -fs $systemConfig/init /init
+    ln -fs --relative $systemConfig/init /sbin/init
   '';
 }
