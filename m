From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/24] resholve: init
Date: Thu, 23 Apr 2020 00:09:02 +0000
Message-ID: <85827.patch.6937d9ed29d4@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/6937d9ed29d4363097a280be565a058b6baa048a
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resholve attempts to resolve executables in shell scripts.
Includes Nix builder for resolving dependencies in Nix-built
shell projects.
---
 pkgs/development/misc/resholve/default.nix    |  13 ++
 pkgs/development/misc/resholve/deps.nix       | 150 ++++++++++++++++++
 .../misc/resholve/resholve-package.nix        |  60 +++++++
 pkgs/development/misc/resholve/resholve.nix   |  78 +++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 5 files changed, 303 insertions(+)
 create mode 100644 pkgs/development/misc/resholve/default.nix
 create mode 100644 pkgs/development/misc/resholve/deps.nix
 create mode 100644 pkgs/development/misc/resholve/resholve-package.nix
 create mode 100644 pkgs/development/misc/resholve/resholve.nix

diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
new file mode 100644
index 000000000000..416d965d9b77
--- /dev/null
+++ b/pkgs/development/misc/resholve/default.nix
@@ -0,0 +1,13 @@
+{ callPackage
+, doCheck ? true
+}:
+let
+  resholve = callPackage ./resholve.nix { inherit doCheck; };
+  resholvePackage =
+    callPackage ./resholve-package.nix { inherit resholve; };
+
+in
+{
+  inherit resholve;
+  inherit resholvePackage;
+}
diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
new file mode 100644
index 000000000000..2aefc0bf7fa5
--- /dev/null
+++ b/pkgs/development/misc/resholve/deps.nix
@@ -0,0 +1,150 @@
+{ stdenv
+, fetchFromGitHub
+, makeWrapper
+, # re2c deps
+  autoreconfHook
+, # py-yajl deps
+  git
+, # oil deps
+  readline
+, cmark
+, python27
+, file
+, glibcLocales
+, oilPatches ? [ ]
+}:
+
+/*
+Notes on specific dependencies:
+- if/when python2.7 is removed from nixpkgs, this may need to figure
+  out how to build oil's vendored python2
+- I'm not sure if glibcLocales is worth the addition here. It's to fix
+  a libc test oil runs. My oil fork just disabled the libc tests, but
+  I haven't quite decided if that's the right long-term call, so I
+  didn't add a patch for it here yet.
+*/
+
+rec {
+  # had to add this as well; 1.3 causes a break here; sticking
+  # to oil's official 1.0.3 dep for now.
+  re2c = stdenv.mkDerivation rec {
+    pname = "re2c";
+    version = "1.0.3";
+    sourceRoot = "${src.name}/re2c";
+    src = fetchFromGitHub {
+      owner = "skvadrik";
+      repo = "re2c";
+      rev = version;
+      sha256 = "0grx7nl9fwcn880v5ssjljhcb9c5p2a6xpwil7zxpmv0rwnr3yqi";
+    };
+    nativeBuildInputs = [ autoreconfHook ];
+    preCheck = ''
+      patchShebangs run_tests.sh
+    '';
+  };
+
+  py-yajl = python27.pkgs.buildPythonPackage rec {
+    pname = "oil-pyyajl";
+    version = "unreleased";
+    src = fetchFromGitHub {
+      owner = "oilshell";
+      repo = "py-yajl";
+      rev = "eb561e9aea6e88095d66abcc3990f2ee1f5339df";
+      sha256 = "17hcgb7r7cy8r1pwbdh8di0nvykdswlqj73c85k6z8m0filj3hbh";
+      fetchSubmodules = true;
+    };
+    # just for submodule IIRC
+    nativeBuildInputs = [ git ];
+  };
+
+  # resholve's primary dependency is this developer build of the oil shell.
+  oildev = python27.pkgs.buildPythonPackage rec {
+    pname = "oil";
+    version = "undefined";
+
+    src = fetchFromGitHub {
+      owner = "oilshell";
+      repo = "oil";
+      rev = "ea80cdad7ae1152a25bd2a30b87fe3c2ad32394a";
+      sha256 = "0pxn0f8qbdman4gppx93zwml7s5byqfw560n079v68qjgzh2brq2";
+
+      /*
+      This feels a little dumb; I assume it's wrongish. I was hoping
+      to be able to filter the source down to knock out parts of the
+      source that I'm not using, but I get errors just trying to get
+      *anything* working with the approaches commented out below.
+
+      On IRC eadwu[m] suggested dropping them in extraPostFetch.
+
+      It's not critical to drop most of these; the primary target is
+      the vendored fork of Python-2.7.13, which is ~ 55M and over 3200
+      files, dozens of which get interpreter script patches in fixup.
+      */
+      extraPostFetch = ''
+        #find . -maxdepth 1 -type d | sort
+        rm -rf Python-2.7.13 benchmarks metrics py-yajl rfc gold web testdata services demo devtools cpp
+        # find . -maxdepth 1 -type d | sort
+      ''; # breakers: doc, pgen2, vendor
+    };
+
+    # src = stdenv.lib.cleanSourceWith {
+    #   src = fetchFromGitHub {
+    #     owner = "oilshell";
+    #     repo = "oil";
+    #     rev = "ea80cdad7ae1152a25bd2a30b87fe3c2ad32394a";
+    #     sha256 = "0pxn0f8qbdman4gppx93zwml7s5byqfw560n079v68qjgzh2brq2";
+    #   };
+    #   filter = stdenv.lib.cleanSourceFilter;
+    # };
+
+    # src = stdenv.lib.sourceByRegex (fetchFromGitHub {
+    #   owner = "oilshell";
+    #   repo = "oil";
+    #   rev = "ea80cdad7ae1152a25bd2a30b87fe3c2ad32394a";
+    #   sha256 = "0pxn0f8qbdman4gppx93zwml7s5byqfw560n079v68qjgzh2brq2";
+    # }) [".*"];
+
+    # TODO: not sure why I'm having to set this for nix-build...
+    #       can anyone tell if I'm doing something wrong?
+    SOURCE_DATE_EPOCH = 315532800;
+
+
+    # These aren't, strictly speaking, nix/nixpkgs specific, but I've
+    # had hell upstreaming them. Pulling from resholve source and
+    # passing in from resholve.nix
+    patches = oilPatches;
+
+    buildInputs = [ readline cmark py-yajl makeWrapper ];
+
+    nativeBuildInputs = [ re2c file ];
+
+    # runtime deps
+    propagatedBuildInputs = with python27.pkgs; [ python27 six typing ];
+
+    doCheck = true;
+    dontStrip = true;
+
+    preBuild = ''
+      build/dev.sh all
+    '';
+
+    # Patch shebangs so Nix can find all executables
+    postPatch = ''
+      patchShebangs asdl build core doctools frontend native oil_lang
+    '';
+
+    _NIX_SHELL_LIBCMARK = "${cmark}/lib/libcmark${stdenv.hostPlatform.extensions.sharedLibrary}";
+
+    # See earlier note on glibcLocales
+    LOCALE_ARCHIVE = stdenv.lib.optionalString (stdenv.buildPlatform.libc == "glibc") "${glibcLocales}/lib/locale/locale-archive";
+
+    meta = {
+      description = "A new unix shell";
+      homepage = "https://www.oilshell.org/";
+      license = with stdenv.lib.licenses; [
+        psfl # Includes a portion of the python interpreter and standard library
+        asl20 # Licence for Oil itself
+      ];
+    };
+  };
+}
diff --git a/pkgs/development/misc/resholve/resholve-package.nix b/pkgs/development/misc/resholve/resholve-package.nix
new file mode 100644
index 000000000000..6f272179ab83
--- /dev/null
+++ b/pkgs/development/misc/resholve/resholve-package.nix
@@ -0,0 +1,60 @@
+{ stdenv, lib, resholve }:
+
+{ pname
+, src
+, version
+, passthru ? { }
+  # resholve-specific API
+  # paths to try resolving
+, scripts
+  # packages to resolve executables from
+, inputs
+, interpreter
+  # see resholve docs for semantics, but fake/fix/keep are all
+  # key: [list] mapped to key:value2;value2
+, fake ? { }
+, fix ? { }
+, keep ? { }
+  # file to inject before first code-line of script
+, prologue ? false
+  # file to inject after last code-line of script
+, epilogue ? false
+  # extra command-line flags passed to resholve; generally the API here
+  # should align with what resholve supports, but flags is helpful if you
+  # need to override the version of resholve in use.
+, flags ? [ ]
+, ...
+}@attrs:
+let
+  inherit stdenv;
+  self = (stdenv.mkDerivation ((removeAttrs attrs [ "scripts" "inputs" "interpreter" "fake" "fix" "keep" "prologue" "epilogue" "flags" ])
+    // {
+    inherit pname version src;
+    buildInputs = [ resholve ];
+    RESHOLVE_PATH = "${lib.makeBinPath inputs}";
+    RESHOLVE_INTERPRETER = interpreter;
+    RESHOLVE_FAKE =
+      toString (lib.mapAttrsToList (name: value: map (y: name + ":" + y) value) fake);
+    RESHOLVE_FIX =
+      toString (lib.mapAttrsToList (name: value: if (!builtins.isList value || builtins.length value == 0) then name else (map (y: name + ":" + y) value)) fix);
+    RESHOLVE_KEEP =
+      toString (lib.mapAttrsToList (name: value: if (!builtins.isList value || builtins.length value == 0) then name else (map (y: name + ":" + y) value)) keep);
+    RESHOLVE_PROLOGUE = stdenv.lib.optionalString prologue prologue;
+    RESHOLVE_EPILOGUE = stdenv.lib.optionalString epilogue epilogue;
+    #LOGLEVEL="INFO";
+    # intentionally not stripping RESHOLVE_PATH or
+    # RESHOLVE_INTERPRETER even empty; required arguments.
+    preFixup = ''
+      for resholve_env_var in RESHOLVE_FAKE RESHOLVE_FIX RESHOLVE_KEEP RESHOLVE_PROLOGUE RESHOLVE_EPILOGUE; do
+        real_var="''${!resholve_env_var}"
+        if [[ -z "$real_var" ]]; then
+          unset -v $resholve_env_var
+        fi
+      done
+      pushd $out
+      resholve --overwrite ${toString (flags ++ scripts)}
+      popd
+    '';
+  }));
+in
+lib.extendDerivation true passthru self
diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
new file mode 100644
index 000000000000..f4d165e3d773
--- /dev/null
+++ b/pkgs/development/misc/resholve/resholve.nix
@@ -0,0 +1,78 @@
+{ stdenv
+, callPackage
+, installShellFiles
+, fetchFromGitHub
+, file
+, findutils
+, gettext
+, python27
+, bats
+, bash
+, doCheck ? true
+}:
+let
+  version = "0.1.1";
+  rSrc = fetchFromGitHub {
+    owner = "abathur";
+    repo = "resholve";
+    rev = "v${version}";
+    hash = "sha256-G3OMPgG7ZyiFX1GqamXJBjdqmylrGueZNAytlgl/rCg=";
+  };
+  deps = callPackage ./deps.nix {
+    /*
+    resholve needs to patch Oil, but trying to avoid adding
+    them all *to* nixpkgs, since they aren't specific to
+    nix/nixpkgs.
+    */
+    oilPatches = [
+      "${rSrc}/0001-add_setup_py.patch"
+      "${rSrc}/0002-add_MANIFEST_in.patch"
+      "${rSrc}/0003-fix_codegen_shebang.patch"
+      "${rSrc}/0004-disable-internal-py-yajl-for-nix-built.patch"
+    ];
+  };
+  resolveTimeDeps = [ file findutils gettext ];
+in
+python27.pkgs.buildPythonApplication {
+  pname = "resholve";
+  inherit version;
+  src = rSrc;
+  format = "other";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  propagatedBuildInputs = [ deps.oildev python27.pkgs.ConfigArgParse ];
+
+  patchPhase = ''
+    for file in resholve; do
+      substituteInPlace $file --subst-var-by version ${version}
+    done
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install resholve $out/bin/
+    installManPage resholve.1
+  '';
+  inherit doCheck;
+  checkInputs = [ bats ];
+  RESHOLVE_PATH = "${stdenv.lib.makeBinPath resolveTimeDeps}";
+
+  # explicit interpreter for test suite; maybe some better way...
+  INTERP = "${bash}/bin/bash";
+  checkPhase = ''
+    PATH=$out/bin:$PATH
+    patchShebangs .
+    ./test.sh
+  '';
+
+  meta = {
+    description = "Resolve external shell-script dependencies";
+    homepage = "https://github.com/abathur/resholve";
+    license = with stdenv.lib.licenses; [
+      mit
+    ];
+    maintainers = with stdenv.lib.maintainers; [ abathur ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d861c494696..5ef09f7fad10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6971,6 +6971,8 @@ in
 
   rescuetime = libsForQt5.callPackage ../applications/misc/rescuetime { };
 
+  resholve = callPackage ../development/misc/resholve { };
+
   reuse = callPackage ../tools/package-management/reuse { };
 
   rewritefs = callPackage ../os-specific/linux/rewritefs { };
