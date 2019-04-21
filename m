From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Support patching nixpkgs
Date: Sun, 21 Apr 2019 22:29:04 +0000
Message-ID: <59990.patch.ea21757a7701@nixpkgs.nixlore.dev>
In-Reply-To: <59990@nixpkgs.nixlore.dev>
References: <59990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59990/commits/ea21757a7701e7ad4431512f117690f11c6b18df
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes you want to track a specific branch of nixpkgs (like
nixpkgs-unstable or some release branch) but you would like to apply some
unmerged pull requests or some other patches to that revision.

Note that overlays are not always sufficient in this case because they don't
work for NixOS modules and you're forced to duplicate code which already
exists in some commit.

In this case you could fork nixpkgs, create a branch based on your desired
upstream branch and cherry-pick the commits you need on top of that
branch. Then everytime you need to upgrade nixpkgs you rebase your branch on
the latest upstream branch that you're tracking. This process works but is a
bit involved and somewhat untransparent.

nixpkgs also supports a simpler and more transparent mechanism to apply some
patches to an existing revision. First you fetch your desired revision of
nixpkgs like for example:

  let
    nixpkgs =
      builtins.fetchTarball {
	url = "https://github.com/NixOS/nixpkgs/archive/86d58407a6bb8ef2e1a58ab50318b149ffd4feda.tar.gz";
	sha256 = "0a2lkvacn78nza9hlmdx9znp1my3c3jf3xyhk9ydw6lxa348b7sl";
      };

Then you import that revision and apply it to a list of patches, for example:

    patchedPkgs = import nixpkgs {
      patches = pkgs : [
	# https://github.com/NixOS/nixpkgs/pull/59950
	(pkgs.fetchpatch {
	  url = https://github.com/NixOS/nixpkgs/commit/1f770d20550a413e508e081ddc08464e9d08ba3d.patch;
	  sha256 = "1nlzx171y3r3jbk0qhvnl711kmdk57jlq4na8f8bs8wz2pbffymr";
	})
      ];
    };
  in patchedPkgs...

Note that `patches` should be a function from a nixpkgs set `pkgs` to a list
of patch files that can be applied to a nixpkgs directory tree. The `pkgs` set
should mainly be used to get the `fetchpatch` function from. Note that `pkgs`
is a nixpkgs set for the specified `localSystem` but without `overlays` and
`crossOverlays` defined.

Overlays are applied after patching which means you can have overlays which
can depend on the patched content.
---
 default.nix              | 28 ++++++++++++++--
 doc/manual.xml           |  1 +
 doc/patching-nixpkgs.xml | 70 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 97 insertions(+), 2 deletions(-)
 create mode 100644 doc/patching-nixpkgs.xml

diff --git a/default.nix b/default.nix
index a74a01719c73..f7b5cdfdf663 100644
--- a/default.nix
+++ b/default.nix
@@ -24,5 +24,29 @@ if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.
   ''
 
 else
-
-  import ./pkgs/top-level/impure.nix
+{
+  # See ./doc/patching-nixpkgs.xml for documentation
+  patches ? (_pkgs : [])
+, ...
+} @ argsWithPatches:
+let
+  unpatchedArgs = builtins.removeAttrs argsWithPatches [ "patches" ];
+  bootstrapArgs = unpatchedArgs // { overlays = []; crossOverlays = []; };
+
+  unpatchedPkgs = impure unpatchedArgs;
+  bootstrapPkgs = impure bootstrapArgs;
+  patchedPkgs = import patchedNixpkgsDir unpatchedArgs;
+
+  impure = import ./pkgs/top-level/impure.nix;
+
+  patchedNixpkgsDir = bootstrapPkgs.applyPatches {
+    name = "nixpkgs-patched";
+    src = ./.;
+    patches = patchList;
+  };
+
+  patchList = patches bootstrapPkgs;
+in
+if builtins.length patchList == 0
+then unpatchedPkgs
+else patchedPkgs
diff --git a/doc/manual.xml b/doc/manual.xml
index f31897aed039..ed58bfdcda8f 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -11,6 +11,7 @@
  <xi:include href="multiple-output.xml" />
  <xi:include href="cross-compilation.xml" />
  <xi:include href="configuration.xml" />
+ <xi:include href="patching-nixpkgs.xml" />
  <xi:include href="functions.xml" />
  <xi:include href="meta.xml" />
  <xi:include href="languages-frameworks/index.xml" />
diff --git a/doc/patching-nixpkgs.xml b/doc/patching-nixpkgs.xml
new file mode 100644
index 000000000000..53597798d4b9
--- /dev/null
+++ b/doc/patching-nixpkgs.xml
@@ -0,0 +1,70 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xml:id="chap-patching-nixpkgs">
+ <title>Patching nixpkgs</title>
+ <para>
+   Sometimes you want to track a specific branch of nixpkgs (like
+   <literal>nixpkgs-unstable</literal> or some release branch) but you would
+   like to apply some unmerged pull requests or some other patches to that
+   revision.
+ </para>
+ <para>
+   Note that overlays are not always sufficient in this case because they don't
+   work for NixOS modules and you're forced to duplicate code which already
+   exists in some commit.
+ </para>
+ <para>
+   In this case you could fork nixpkgs, create a branch based on your desired
+   upstream branch and cherry-pick the commits you need on top of that
+   branch. Then everytime you need to upgrade nixpkgs you rebase your branch on
+   the latest upstream branch that you're tracking. This process works but is a
+   bit involved and somewhat untransparent.
+ </para>
+ <para>
+   nixpkgs also supports a simpler and more transparent mechanism to apply some
+   patches to an existing revision. First you fetch your desired revision of
+   nixpkgs like for example:
+   <programlisting>
+     let
+       nixpkgs =
+         builtins.fetchTarball {
+           url = "https://github.com/NixOS/nixpkgs/archive/86d58407a6bb8ef2e1a58ab50318b149ffd4feda.tar.gz";
+           sha256 = "0a2lkvacn78nza9hlmdx9znp1my3c3jf3xyhk9ydw6lxa348b7sl";
+         };
+   </programlisting>
+   Then you import that revision and apply it to a list of patches, for example:
+   <programlisting>
+       patchedPkgs = import nixpkgs {
+         patches = pkgs : [
+           # https://github.com/NixOS/nixpkgs/pull/59950
+           (pkgs.fetchpatch {
+             url = https://github.com/NixOS/nixpkgs/commit/1f770d20550a413e508e081ddc08464e9d08ba3d.patch;
+             sha256 = "1nlzx171y3r3jbk0qhvnl711kmdk57jlq4na8f8bs8wz2pbffymr";
+           })
+         ];
+         overlays = [ ... ];
+         config = { ... };
+         localSystem = { ... };
+       };
+     in patchedPkgs...
+   </programlisting>
+ </para>
+ <para>
+   Note that <literal>patches</literal> should be a function from a nixpkgs set
+   <literal>pkgs</literal> to a list of patch files that can be applied to a
+   nixpkgs directory tree. The <literal>pkgs</literal> set should mainly be used
+   to get the <literal>fetchpatch</literal> or <literal>fetchurl</literal>
+   functions from. Note that <literal>pkgs</literal> is a nixpkgs set for the
+   specified <literal>localSystem</literal> and <literal>config</literal> but
+   without <literal>overlays</literal> and <literal>crossOverlays</literal> defined.
+ </para>
+ <para>
+   Overlays are applied after patching which means you can have overlays which
+   can depend on the patched content.
+ </para>
+ <para>
+   Note that the implementation uses <link
+   xlink:href="https://nixos.wiki/wiki/Import_From_Derivation">IFD (Import From
+   Derivation)</link>.
+  </para>
+</chapter>
