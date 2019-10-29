From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:00:51 +0000
Message-ID: <72244.patch.cedfd6edd1d1@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/cedfd6edd1d10017b136d356dc46a41d8d0728ab
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/idris.section.md  | 144 -------------------
 doc/languages-frameworks/idris.section.org | 157 +++++++++++++++++++++
 2 files changed, 157 insertions(+), 144 deletions(-)
 delete mode 100644 doc/languages-frameworks/idris.section.md
 create mode 100644 doc/languages-frameworks/idris.section.org

diff --git a/doc/languages-frameworks/idris.section.md b/doc/languages-frameworks/idris.section.md
deleted file mode 100644
index 8d7962d7fb9b..000000000000
--- a/doc/languages-frameworks/idris.section.md
+++ /dev/null
@@ -1,144 +0,0 @@
-# Idris
-
-## Installing Idris
-
-The easiest way to get a working idris version is to install the `idris` attribute:
-
-```
-$ # On NixOS
-$ nix-env -i nixos.idris
-$ # On non-NixOS
-$ nix-env -i nixpkgs.idris
-```
-
-This however only provides the `prelude` and `base` libraries. To install idris with additional libraries, you can use the `idrisPackages.with-packages` function, e.g. in an overlay in `~/.config/nixpkgs/overlays/my-idris.nix`:
-
-```nix
-self: super: {
-  myIdris = with self.idrisPackages; with-packages [ contrib pruviloj ];
-}
-```
-
-And then:
-
-```
-$ # On NixOS
-$ nix-env -iA nixos.myIdris
-$ # On non-NixOS
-$ nix-env -iA nixpkgs.myIdris
-```
-
-To see all available Idris packages:
-```
-$ # On NixOS
-$ nix-env -qaPA nixos.idrisPackages
-$ # On non-NixOS
-$ nix-env -qaPA nixpkgs.idrisPackages
-```
-
-Similarly, entering a `nix-shell`:
-```
-$ nix-shell -p 'idrisPackages.with-packages (with idrisPackages; [ contrib pruviloj ])'
-```
-
-## Starting Idris with library support
-
-To have access to these libraries in idris, call it with an argument `-p <library name>` for each library:
-
-```
-$ nix-shell -p 'idrisPackages.with-packages (with idrisPackages; [ contrib pruviloj ])'
-[nix-shell:~]$ idris -p contrib -p pruviloj
-```
-
-A listing of all available packages the Idris binary has access to is available via `--listlibs`:
-
-```
-$ idris --listlibs
-00prelude-idx.ibc
-pruviloj
-base
-contrib
-prelude
-00pruviloj-idx.ibc
-00base-idx.ibc
-00contrib-idx.ibc
-```
-
-## Building an Idris project with Nix
-
-As an example of how a Nix expression for an Idris package can be created, here is the one for `idrisPackages.yaml`:
-
-```nix
-{ build-idris-package
-, fetchFromGitHub
-, contrib
-, lightyear
-, lib
-}:
-build-idris-package  {
-  name = "yaml";
-  version = "2018-01-25";
-
-  # This is the .ipkg file that should be built, defaults to the package name
-  # In this case it should build `Yaml.ipkg` instead of `yaml.ipkg`
-  # This is only necessary because the yaml packages ipkg file is
-  # different from its package name here.
-  ipkgName = "Yaml";
-  # Idris dependencies to provide for the build
-  idrisDeps = [ contrib lightyear ];
-
-  src = fetchFromGitHub {
-    owner = "Heather";
-    repo = "Idris.Yaml";
-    rev = "5afa51ffc839844862b8316faba3bafa15656db4";
-    sha256 = "1g4pi0swmg214kndj85hj50ccmckni7piprsxfdzdfhg87s0avw7";
-  };
-
-  meta = {
-    description = "Idris YAML lib";
-    homepage = https://github.com/Heather/Idris.Yaml;
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
-```
-
-Assuming this file is saved as `yaml.nix`, it's buildable using
-
-```
-$ nix-build -E '(import <nixpkgs> {}).idrisPackages.callPackage ./yaml.nix {}'
-```
-
-Or it's possible to use
-
-```nix
-with import <nixpkgs> {};
-
-{
-  yaml = idrisPackages.callPackage ./yaml.nix {};
-}
-```
-
-in another file (say `default.nix`) to be able to build it with
-
-```
-$ nix-build -A yaml
-```
-
-## Passing options to `idris` commands
-
-The `build-idris-package` function provides also optional input values to set additional options for the used `idris` commands.
-
-Specifically, you can set `idrisBuildOptions`, `idrisTestOptions`, `idrisInstallOptions` and `idrisDocOptions` to provide additional options to the `idris` command respectively when building, testing, installing and generating docs for your package.
-
-For example you could set
-
-```
-build-idris-package {
-  idrisBuildOptions = [ "--log" "1" "--verbose" ]
-
-  ...
-}
-```
-
-to require verbose output during `idris` build phase.
diff --git a/doc/languages-frameworks/idris.section.org b/doc/languages-frameworks/idris.section.org
new file mode 100644
index 000000000000..3f5cd61f1625
--- /dev/null
+++ b/doc/languages-frameworks/idris.section.org
@@ -0,0 +1,157 @@
+* Idris
+
+** Installing Idris
+
+The easiest way to get a working idris version is to install the =idris=
+attribute:
+
+#+BEGIN_EXAMPLE
+  $ # On NixOS
+  $ nix-env -i nixos.idris
+  $ # On non-NixOS
+  $ nix-env -i nixpkgs.idris
+#+END_EXAMPLE
+
+This however only provides the =prelude= and =base= libraries. To
+install idris with additional libraries, you can use the
+=idrisPackages.with-packages= function, e.g. in an overlay in
+=~/.config/nixpkgs/overlays/my-idris.nix=:
+
+#+BEGIN_EXAMPLE
+  self: super: {
+    myIdris = with self.idrisPackages; with-packages [ contrib pruviloj ];
+  }
+#+END_EXAMPLE
+
+And then:
+
+#+BEGIN_EXAMPLE
+  $ # On NixOS
+  $ nix-env -iA nixos.myIdris
+  $ # On non-NixOS
+  $ nix-env -iA nixpkgs.myIdris
+#+END_EXAMPLE
+
+To see all available Idris packages:
+
+#+BEGIN_EXAMPLE
+  $ # On NixOS
+  $ nix-env -qaPA nixos.idrisPackages
+  $ # On non-NixOS
+  $ nix-env -qaPA nixpkgs.idrisPackages
+#+END_EXAMPLE
+
+Similarly, entering a =nix-shell=:
+
+#+BEGIN_EXAMPLE
+  $ nix-shell -p 'idrisPackages.with-packages (with idrisPackages; [ contrib pruviloj ])'
+#+END_EXAMPLE
+
+** Starting Idris with library support
+
+To have access to these libraries in idris, call it with an argument
+=-p <library name>= for each library:
+
+#+BEGIN_EXAMPLE
+  $ nix-shell -p 'idrisPackages.with-packages (with idrisPackages; [ contrib pruviloj ])'
+  [nix-shell:~]$ idris -p contrib -p pruviloj
+#+END_EXAMPLE
+
+A listing of all available packages the Idris binary has access to is
+available via =--listlibs=:
+
+#+BEGIN_EXAMPLE
+  $ idris --listlibs
+  00prelude-idx.ibc
+  pruviloj
+  base
+  contrib
+  prelude
+  00pruviloj-idx.ibc
+  00base-idx.ibc
+  00contrib-idx.ibc
+#+END_EXAMPLE
+
+** Building an Idris project with Nix
+
+As an example of how a Nix expression for an Idris package can be
+created, here is the one for =idrisPackages.yaml=:
+
+#+BEGIN_EXAMPLE
+  { build-idris-package
+  , fetchFromGitHub
+  , contrib
+  , lightyear
+  , lib
+  }:
+  build-idris-package  {
+    name = "yaml";
+    version = "2018-01-25";
+
+    # This is the .ipkg file that should be built, defaults to the package name
+    # In this case it should build `Yaml.ipkg` instead of `yaml.ipkg`
+    # This is only necessary because the yaml packages ipkg file is
+    # different from its package name here.
+    ipkgName = "Yaml";
+    # Idris dependencies to provide for the build
+    idrisDeps = [ contrib lightyear ];
+
+    src = fetchFromGitHub {
+      owner = "Heather";
+      repo = "Idris.Yaml";
+      rev = "5afa51ffc839844862b8316faba3bafa15656db4";
+      sha256 = "1g4pi0swmg214kndj85hj50ccmckni7piprsxfdzdfhg87s0avw7";
+    };
+
+    meta = {
+      description = "Idris YAML lib";
+      homepage = https://github.com/Heather/Idris.Yaml;
+      license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.brainrape ];
+    };
+  }
+#+END_EXAMPLE
+
+Assuming this file is saved as =yaml.nix=, it's buildable using
+
+#+BEGIN_EXAMPLE
+  $ nix-build -E '(import <nixpkgs> {}).idrisPackages.callPackage ./yaml.nix {}'
+#+END_EXAMPLE
+
+Or it's possible to use
+
+#+BEGIN_EXAMPLE
+  with import <nixpkgs> {};
+
+  {
+    yaml = idrisPackages.callPackage ./yaml.nix {};
+  }
+#+END_EXAMPLE
+
+in another file (say =default.nix=) to be able to build it with
+
+#+BEGIN_EXAMPLE
+  $ nix-build -A yaml
+#+END_EXAMPLE
+
+** Passing options to =idris= commands
+
+The =build-idris-package= function provides also optional input values
+to set additional options for the used =idris= commands.
+
+Specifically, you can set =idrisBuildOptions=, =idrisTestOptions=,
+=idrisInstallOptions= and =idrisDocOptions= to provide additional
+options to the =idris= command respectively when building, testing,
+installing and generating docs for your package.
+
+For example you could set
+
+#+BEGIN_EXAMPLE
+  build-idris-package {
+    idrisBuildOptions = [ "--log" "1" "--verbose" ]
+
+    ...
+  }
+#+END_EXAMPLE
+
+to require verbose output during =idris= build phase.
