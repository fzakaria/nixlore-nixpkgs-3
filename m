From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/confinement: add i18n glibcLocales to confined services
Date: Sun, 10 May 2020 11:20:17 +0000
Message-ID: <87484.patch.231a8f581aaa@nixpkgs.nixlore.dev>
In-Reply-To: <87484@nixpkgs.nixlore.dev>
References: <87484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87484/commits/231a8f581aaa1a276842906a2cb3d1dc4d218fdc
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Programs within the chroot will have pkgs.glibcLocale but not the
environment-defined $LOCALE_ARCHIVE, leading to subtle bugs that can be
hard to figure.

Always include i18n locales to avoid thoses, there already is another
locales anyway, and add a test to make sure it works.
---
 nixos/doc/manual/release-notes/rl-2009.xml     | 10 ++++++++++
 nixos/modules/security/systemd-confinement.nix | 14 ++++++++++----
 nixos/tests/systemd-confinement.nix            |  8 ++++++--
 3 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index de409240c703..226995ee891c 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -360,6 +360,16 @@ php.override {
      The default output of <literal>buildGoPackage</literal> is now <literal>$out</literal> instead of <literal>$bin</literal>.
    </para>
    </listitem>
+   <listitem>
+    <para>
+     The <literal>systemd.services._name_.confinement</literal> default
+     packages list now includes <literal>config.i18n.glibcLocales</literal>.
+     In many cases, <literal>pkgs.glibcLocales</literal> got pulled in
+     resulting in subtle bugs; since the default systemd service environment
+     sets <literal>$LOCALE_ARCHIVE</literal> the automatically pulled version
+     was not used.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
index cd4eb81dbe19..4f45d5c48de3 100644
--- a/nixos/modules/security/systemd-confinement.nix
+++ b/nixos/modules/security/systemd-confinement.nix
@@ -48,9 +48,13 @@ in {
           ${lib.concatMapStringsSep ", " mkScOption [
             "ExecReload" "ExecStartPost" "ExecStartPre" "ExecStop"
             "ExecStopPost"
-          ]} and ${mkScOption "ExecStart"} options. If you want to have all the
-          dependencies of this systemd unit, you can use
-          <option>confinement.fullUnit</option>.
+          ]} and ${mkScOption "ExecStart"} options as well as binSh if set and
+          i18n.glibcLocales.
+          If you want to have all the dependencies of this systemd unit, you
+          can use <option>confinement.fullUnit</option>.
+          If you do not want any of the default packages you can set reset it
+          with lib.mkForce or mkOverride, but will need to specify all the
+          unit's packages.
 
           <note><para>The store paths listed in <option>path</option> are
           <emphasis role="strong">not</emphasis> included in the closure as
@@ -103,6 +107,7 @@ in {
         rootName = "${mkPathSafeName name}-chroot";
         inherit (config.confinement) binSh fullUnit;
         wantsAPIVFS = lib.mkDefault (config.confinement.mode == "full-apivfs");
+        i18nGlibcLocales = toplevelConfig.i18n.glibcLocales;
       in lib.mkIf config.confinement.enable {
         serviceConfig = {
           RootDirectory = pkgs.runCommand rootName {} "mkdir \"$out\"";
@@ -139,7 +144,8 @@ in {
           unitAttrs = toplevelConfig.systemd.units."${name}.service";
           allPkgs = lib.singleton (builtins.toJSON unitAttrs);
           unitPkgs = if fullUnit then allPkgs else execPkgs;
-        in unitPkgs ++ lib.optional (binSh != null) binSh;
+        in unitPkgs ++ lib.optional (binSh != null) binSh
+                    ++ lib.singleton i18nGlibcLocales;
       };
     }));
   };
diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
index ebf6d218fd68..bb20e3884431 100644
--- a/nixos/tests/systemd-confinement.nix
+++ b/nixos/tests/systemd-confinement.nix
@@ -51,7 +51,8 @@ import ./make-test-python.nix {
               )
         '';
       }
-      { testScript = ''
+      { config.confinement.packages = [ pkgs.perl ];
+        testScript = ''
           with subtest("full confinement with APIVFS"):
               machine.fail(
                   "chroot-exec ls -l /etc",
@@ -59,7 +60,10 @@ import ./make-test-python.nix {
                   "chroot-exec chown 65534 /bin",
               )
               machine.succeed(
-                  'test "$(chroot-exec id -u)" = 0', "chroot-exec chown 0 /bin",
+                  'test "$(chroot-exec id -u)" = 0',
+                  "chroot-exec chown 0 /bin",
+                  # this tests locale works
+                  'test "$(chroot-exec \'${pkgs.perl}/bin/perl -e "printf \\"1\\n\\""\')" = 1',
               )
         '';
       }
