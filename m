From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] doc: default to the nixpkgs prefix
Date: Thu, 15 Nov 2018 20:19:13 +0000
Message-ID: <50427.patch.ba75aa545142@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427/commits/ba75aa545142b3ef412eecaa1ae709a9781b7579
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the docs to instruct the users to use:

    nix-env -A nixpkgs.hello

Instead of:

    nix-env -A nixos.hello
---
 doc/languages-frameworks/haskell.section.md             | 8 ++++----
 doc/languages-frameworks/idris.section.md               | 6 ------
 doc/languages-frameworks/rust.section.md                | 6 +++---
 nixos/doc/manual/configuration/ad-hoc-packages.xml      | 2 +-
 nixos/doc/manual/configuration/declarative-packages.xml | 4 ++--
 5 files changed, 10 insertions(+), 16 deletions(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 7677c366191f..11cd7339f1ec 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -72,16 +72,16 @@ default. To figure out the proper attribute path, it's easiest to query for the
 path of a well-known Nixpkgs package, i.e.:
 ```
 $ nix-env -qaP coreutils
-nixos.coreutils  coreutils-8.23
+nixpkgs.coreutils  coreutils-8.23
 ```
 
 If your system responds like that (most NixOS installations will), then the
-attribute path to `haskellPackages` is `nixos.haskellPackages`. Thus, if you
+attribute path to `haskellPackages` is `nixpkgs.haskellPackages`. Thus, if you
 want to use `nix-env` without giving an explicit `-f` flag, then that's the way
 to do it:
 ```shell
-nix-env -qaP -A nixos.haskellPackages
-nix-env -iA nixos.haskellPackages.cabal-install
+nix-env -qaP -A nixpkgs.haskellPackages
+nix-env -iA nixpkgs.haskellPackages.cabal-install
 ```
 
 Our current default compiler is GHC 7.10.x and the `haskellPackages` set
diff --git a/doc/languages-frameworks/idris.section.md b/doc/languages-frameworks/idris.section.md
index 50979d76d98b..9dc16bf4af4b 100644
--- a/doc/languages-frameworks/idris.section.md
+++ b/doc/languages-frameworks/idris.section.md
@@ -5,9 +5,6 @@
 The easiest way to get a working idris version is to install the `idris` attribute:
 
 ```
-$ # On NixOS
-$ nix-env -i nixos.idris
-$ # On non-NixOS
 $ nix-env -i nixpkgs.idris
 ```
 
@@ -19,9 +16,6 @@ $ nix-env -iE 'pkgs: pkgs.idrisPackages.with-packages (with pkgs.idrisPackages;
 
 To see all available Idris packages:
 ```
-$ # On NixOS
-$ nix-env -qaPA nixos.idrisPackages
-$ # On non-NixOS
 $ nix-env -qaPA nixpkgs.idrisPackages
 ```
 
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 4549bbd1686b..84291734fa67 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -70,7 +70,7 @@ build-time.
 
 When run, `cargo build` produces a file called `Cargo.lock`,
 containing pinned versions of all dependencies. Nixpkgs contains a
-tool called `carnix` (`nix-env -iA nixos.carnix`), which can be used
+tool called `carnix` (`nix-env -iA nixpkgs.carnix`), which can be used
 to turn a `Cargo.lock` into a Nix expression.
 
 That Nix expression calls `rustc` directly (hence bypassing Cargo),
@@ -380,11 +380,11 @@ in the `~/.config/nixpkgs/overlays` directory.
 
 The latest version can be installed with the following command:
 
-    $ nix-env -Ai nixos.latest.rustChannels.stable.rust
+    $ nix-env -Ai nixpkgs.latest.rustChannels.stable.rust
 
 Or using the attribute with nix-shell:
 
-    $ nix-shell -p nixos.latest.rustChannels.stable.rust
+    $ nix-shell -p nixpkgs.latest.rustChannels.stable.rust
 
 To install the beta or nightly channel, "stable" should be substituted by
 "nightly" or "beta", or
diff --git a/nixos/doc/manual/configuration/ad-hoc-packages.xml b/nixos/doc/manual/configuration/ad-hoc-packages.xml
index 19159d8db5b6..cd4ae3d4e29b 100644
--- a/nixos/doc/manual/configuration/ad-hoc-packages.xml
+++ b/nixos/doc/manual/configuration/ad-hoc-packages.xml
@@ -9,7 +9,7 @@
   With the command <command>nix-env</command>, you can install and uninstall
   packages from the command line. For instance, to install Mozilla Thunderbird:
 <screen>
-$ nix-env -iA nixos.thunderbird</screen>
+$ nix-env -iA nixpkgs.thunderbird</screen>
   If you invoke this as root, the package is installed in the Nix profile
   <filename>/nix/var/nix/profiles/default</filename> and visible to all users
   of the system; otherwise, the package ends up in
diff --git a/nixos/doc/manual/configuration/declarative-packages.xml b/nixos/doc/manual/configuration/declarative-packages.xml
index be9884fe9dce..204ddc02f889 100644
--- a/nixos/doc/manual/configuration/declarative-packages.xml
+++ b/nixos/doc/manual/configuration/declarative-packages.xml
@@ -23,11 +23,11 @@
   You can get a list of the available packages as follows:
 <screen>
 $ nix-env -qaP '*' --description
-nixos.firefox   firefox-23.0   Mozilla Firefox - the browser, reloaded
+nixpkgs.firefox   firefox-23.0   Mozilla Firefox - the browser, reloaded
 <replaceable>...</replaceable>
 </screen>
   The first column in the output is the <emphasis>attribute name</emphasis>,
-  such as <literal>nixos.thunderbird</literal>. (The <literal>nixos</literal>
+  such as <literal>nixpkgs.thunderbird</literal>. (The <literal>nixpkgs</literal>
   prefix allows distinguishing between different channels that you might have.)
  </para>
 
