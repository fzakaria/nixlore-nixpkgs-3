From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] portmod: modernize
Date: Sat, 02 Jan 2027 14:11:28 +0000
Message-ID: <610635.patch.863e15a4ca39@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/863e15a4ca3937dbf5091759e36bc115dedf0717
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmod/package.nix | 204 ++++++++++++++--------------
 1 file changed, 103 insertions(+), 101 deletions(-)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index ba33e49553aa..7e75fb7240c8 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -1,159 +1,161 @@
 {
   lib,
+  stdenv,
+  fetchFromGitLab,
+  _experimental-update-script-combinators,
   bubblewrap,
   cacert,
+  cargo,
   cctools,
-  fetchFromGitLab,
   git,
+  gitUpdater,
   imagemagick,
+  installShellFiles,
+  nix-update-script,
   openmw,
   pkg-config,
   python3Packages,
   rustPlatform,
-  stdenv,
+  rustc,
   tes3cmd,
   tr-patcher,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
   zstd,
 }:
 
-let
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "portmod";
   version = "2.9.3";
+  pyproject = true;
 
   src = fetchFromGitLab {
     owner = "portmod";
-    repo = "Portmod";
-    tag = "v${version}";
+    repo = "portmod";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-H5Y+oSGiPFLOUORVsI6xW7P4REA6oGYKNqxBp5BLgGQ=";
   };
 
-  portmod-rust = rustPlatform.buildRustPackage {
-    inherit src version;
-    pname = "portmod-rust";
-
-    cargoHash = "sha256-WT1jn0j47SgCorrR5Rak16nkqF56YuYpLYW2/xZkNfk=";
-
-    nativeBuildInputs = [
-      pkg-config
-      python3Packages.python
-    ];
-
-    buildInputs = [ zstd ];
-
-    # PyO3 extension modules resolve Python symbols at load time
-    env.RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";
+  # let sandboxed pybuilds read the Nix store, where python and its libraries live
+  postPatch = ''
+    substituteInPlace portmod/execute.py \
+      --replace-fail '"/opt",' '"/opt", "/nix/store",'
 
-    doCheck = false;
-  };
+    substituteInPlace doc/conf.py \
+      --replace-fail 'man_make_section_directory = True' 'man_make_section_directory = False'
+  '';
 
-  bin-programs = [
-    git
-    python3Packages.virtualenv
-    tr-patcher
-    tes3cmd
-    imagemagick
-    openmw
+  nativeBuildInputs = [
+    cargo
+    installShellFiles
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ]
-  # portmod runs otool to find the libraries the sandbox must allow
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
+  ++ (with python3Packages; [
+    argcomplete
+    autodocsumm
+    sphinx-argparse
+    sphinx-autodoc-typehints
+    sphinxHook
+    sphinxcontrib-apidoc
+  ]);
 
-in
-python3Packages.buildPythonApplication {
-  inherit src version;
+  buildInputs = [ zstd ];
 
-  pname = "portmod";
-  pyproject = true;
+  # The tests run portmod's sandbox (sandbox-exec on darwin), which cannot run inside the Nix build sandbox there
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
-  # build the rust library independently
-  prePatch = ''
-    substituteInPlace setup.py \
-      --replace "from setuptools_rust import Binding, RustExtension, Strip" "" \
-      --replace "RustExtension(\"portmodlib.portmod\", binding=Binding.PyO3, strip=Strip.Debug)" ""
+  nativeCheckInputs = [
+    bubblewrap
+    git
+    python3Packages.pytestCheckHook
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
-    substituteInPlace pyproject.toml \
-      --replace '"setuptools-rust"' ""
-  '';
+  postInstall = ''
+    rm $out/bin/portmod-gui
+    cp $out/${python3Packages.python.sitePackages}/portmodlib/portmod*.so portmodlib/
 
-  # let sandboxed pybuilds read the Nix store, where python and its libraries live
-  postPatch = ''
-    substituteInPlace portmod/execute.py \
-      --replace-fail '"/opt",' '"/opt", "/nix/store",'
+    installShellCompletion --cmd portmod \
+      --bash <(register-python-argcomplete portmod --shell bash) \
+      --fish <(register-python-argcomplete portmod --shell fish) \
+      --zsh <(register-python-argcomplete portmod --shell zsh)
   '';
 
-  nativeBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [
     setuptools
-    wheel
+    setuptools-rust
+    setuptools-scm
   ];
 
-  propagatedBuildInputs = with python3Packages; [
-    setuptools-scm
-    setuptools
-    requests
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-WT1jn0j47SgCorrR5Rak16nkqF56YuYpLYW2/xZkNfk=";
+  };
+
+  dependencies = with python3Packages; [
+    argcomplete
     chardet
     colorama
-    deprecated
-    restrictedpython
-    appdirs
+    fasteners
     gitpython
+    packaging
+    patool
     progressbar2
     python-sat
     redbaron
-    patool
-    packaging
-    fasteners
+    requests
+    restrictedpython
   ];
 
-  nativeCheckInputs =
-    with python3Packages;
-    [
-      pytestCheckHook
-    ]
-    ++ bin-programs;
-
-  # The tests run portmod's sandbox (sandbox-exec on darwin), which cannot run inside the Nix build sandbox there
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  preCheck = ''
-    cp ${portmod-rust}/lib/libportmod${stdenv.hostPlatform.extensions.sharedLibrary} portmodlib/portmod.so
-    export HOME=$(mktemp -d)
-  '';
+  makeWrapperArgs = [
+    "--set-default"
+    "GIT_SSL_CAINFO"
+    "${cacert}/etc/ssl/certs/ca-bundle.crt"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath (
+      [
+        git
+        imagemagick
+        openmw
+        tes3cmd
+        tr-patcher
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ]
+      # portmod runs otool to find the libraries the sandbox must allow
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ]
+    ))
+  ]
+  # openmw-mods only looks for /Applications/OpenMW.app on darwin
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--set-default"
+    "OPENMW_VERSION_FILE"
+    "${openmw}/Applications/OpenMW.app/Contents/Resources/resources/version"
+  ];
 
   pythonImportsCheck = [
     "portmod"
     "portmodlib.portmod"
   ];
 
-  # some test require network access
-  disabledTests = [
-    "test_masters_esp"
-    "test_logging"
-    "test_execute_network_permissions"
-    "test_execute_permissions_bleed"
-    "test_git"
-    "test_sync"
-    "test_manifest"
-    "test_add_repo"
-    "test_init_prefix_interactive"
-    "test_scan_sources"
-    "test_unpack"
-  ];
-
-  # for some reason, installPhase doesn't copy the compiled binary
-  postInstall = ''
-    cp ${portmod-rust}/lib/libportmod${stdenv.hostPlatform.extensions.sharedLibrary} $out/${python3Packages.python.sitePackages}/portmodlib/portmod.so
+  sphinxBuilders = [ "man" ];
 
-    makeWrapperArgs+=("--prefix" "GIT_SSL_CAINFO" ":" "${cacert}/etc/ssl/certs/ca-bundle.crt" \
-      "--prefix" "PATH" ":" "${lib.makeBinPath bin-programs}")
-  ''
-  # openmw-mods only looks for /Applications/OpenMW.app on darwin
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    makeWrapperArgs+=("--set-default" "OPENMW_VERSION_FILE" "${openmw}/Applications/OpenMW.app/Contents/Resources/resources/version")
-  '';
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (gitUpdater { rev-prefix = "v"; }).command
+    (nix-update-script { extraArgs = [ "--version=skip" ]; })
+  ];
 
   meta = {
     description = "Mod manager for openMW based on portage";
     homepage = "https://gitlab.com/portmod/portmod";
+    changelog = "https://gitlab.com/portmod/portmod/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ marius851000 ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "portmod";
   };
-}
+})
