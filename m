From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos: default `environment.homeBinInPath` to false"
Date: Tue, 31 Mar 2020 16:34:31 +0000
Message-ID: <83881.patch.19a0c94af340@nixpkgs.nixlore.dev>
In-Reply-To: <83881@nixpkgs.nixlore.dev>
References: <83881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83881/commits/19a0c94af340d38374d0d92c5e31f65f72abbb83
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a06529b7adbfe39e06c10d0c539418d130f2fecc. Having
~/bin in $PATH has been the case in NixOS since forever or so, so I
don't see a strong reason for changing this. People who don't want
this can set environment.homeBinInPath to false now.
---
 nixos/doc/manual/release-notes/rl-2003.xml  | 7 -------
 nixos/modules/config/shells-environment.nix | 2 +-
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
index 76b12af362f8..34691266d72d 100644
--- a/nixos/doc/manual/release-notes/rl-2003.xml
+++ b/nixos/doc/manual/release-notes/rl-2003.xml
@@ -225,13 +225,6 @@ services.xserver.displayManager.defaultSession = "xfce+icewm";
      The osquery module has been removed.
     </para>
    </listitem>
-   <listitem>
-    <para>
-      Going forward, <literal>~/bin</literal> in the users home directory will no longer be in <literal>PATH</literal> by default.
-      If you depend on this you should set the option <literal>environment.homeBinInPath</literal> to <literal>true</literal>.
-      The aforementioned option was added this release.
-    </para>
-   </listitem>
    <listitem>
     <para>
       The <literal>buildRustCrate</literal> infrastructure now produces <literal>lib</literal> outputs in addition to the <literal>out</literal> output.
diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index a0a20228a742..b79e16cd7979 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -122,7 +122,7 @@ in
       description = ''
         Include ~/bin/ in $PATH.
       '';
-      default = false;
+      default = true;
       type = types.bool;
     };
 
