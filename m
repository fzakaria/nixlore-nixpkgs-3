From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electrum-ltc: 4.2.2.1 -> 4.9.0
Date: Mon, 23 Nov 2026 15:57:41 +0000
Message-ID: <592169.patch.0c556ff1f2b4@nixpkgs.nixlore.dev>
In-Reply-To: <592169@nixpkgs.nixlore.dev>
References: <592169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592169/commits/0c556ff1f2b4fcc315bcf59bcba901ef364468ad
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch from the unmaintained pooler upstream (last release 2022) to
the maintained ltc-electrum fork. 4.2.2.1 is affected by
CVE-2026-117601, fixed in 4.8.3.

Build libmwebd from contrib/mwebd with buildGoModule, compile the
locale submodule, move to Qt6, and run the subset of upstream tests
that pass on Litecoin.

Assisted-by: OpenCode:muse-spark-1.3-contributor
Assisted-by: agy:gemini-neon
---
 .../electrum/ltc-aiorpcX-version-bump.patch   |  42 ---
 pkgs/by-name/el/electrum-ltc/package.nix      | 262 ++++++++++--------
 2 files changed, 140 insertions(+), 164 deletions(-)
 delete mode 100644 pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch

diff --git a/pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch b/pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch
deleted file mode 100644
index a726ca678c59..000000000000
--- a/pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff --git a/contrib/deterministic-build/requirements.txt b/contrib/deterministic-build/requirements.txt
-index 7441e3389..2a4718f96 100644
---- a/contrib/deterministic-build/requirements.txt
-+++ b/contrib/deterministic-build/requirements.txt
-@@ -74,9 +74,8 @@ aiohttp==3.8.1 \
- aiohttp-socks==0.7.1 \
-     --hash=sha256:2215cac4891ef3fa14b7d600ed343ed0f0a670c23b10e4142aa862b3db20341a \
-     --hash=sha256:94bcff5ef73611c6c6231c2ffc1be4af1599abec90dbd2fdbbd63233ec2fb0ff
--aiorpcX==0.22.1 \
--    --hash=sha256:6026f7bed3432e206589c94dcf599be8cd85b5736b118c7275845c1bd922a553 \
--    --hash=sha256:e74f9fbed3fd21598e71fe05066618fc2c06feec504fe29490ddda05fdbdde62
-+aiorpcX==0.23.1 \
-+    --hash=sha256:5b23002f1a4d5d3085e31555a07519c5ef8d4c40071eb499556ffda8114860a2
- aiosignal==1.2.0 \
-     --hash=sha256:26e62109036cd181df6e6ad646f91f0dcfd05fe16d0cb924138ff2ab75d64e3a \
-     --hash=sha256:78ed67db6c7b7ced4f98e495e572106d5c432a93e1ddd1bf475e1dc05f5b7df2
-diff --git a/contrib/requirements/requirements.txt b/contrib/requirements/requirements.txt
-index 04b0a77f3..2330ea921 100644
---- a/contrib/requirements/requirements.txt
-+++ b/contrib/requirements/requirements.txt
-@@ -1,7 +1,7 @@
- qrcode
- protobuf>=3.12
- qdarkstyle>=2.7
--aiorpcx>=0.22.0,<0.23
-+aiorpcx>=0.22.0
- aiohttp>=3.3.0,<4.0.0
- aiohttp_socks>=0.3
- certifi
-diff --git a/run_electrum b/run_electrum
-index a1b30f29e..cb22f8724 100755
---- a/run_electrum
-+++ b/run_electrum
-@@ -67,8 +67,6 @@ def check_imports():
-         import aiorpcx
-     except ImportError as e:
-         sys.exit(f"Error: {str(e)}. Try 'sudo python3 -m pip install <module-name>'")
--    if not ((0, 22, 0) <= aiorpcx._version < (0, 23)):
--        raise RuntimeError(f'aiorpcX version {aiorpcx._version} does not match required: 0.22.0<=ver<0.23')
-     # the following imports are for pyinstaller
-     from google.protobuf import descriptor
-     from google.protobuf import message
diff --git a/pkgs/by-name/el/electrum-ltc/package.nix b/pkgs/by-name/el/electrum-ltc/package.nix
index 75cfb73d5d52..f4cc207527e8 100644
--- a/pkgs/by-name/el/electrum-ltc/package.nix
+++ b/pkgs/by-name/el/electrum-ltc/package.nix
@@ -1,68 +1,75 @@
 {
   lib,
   stdenv,
-  fetchurl,
   fetchFromGitHub,
-  python3,
-  zbar,
-  secp256k1,
+  buildGoModule,
+  gettext,
+  python3Packages,
+  zxing-cpp,
   enableQt ? true,
-  qt5,
+  qt6,
+  enablePythonEcdsa ? false,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
 let
-  version = "4.2.2.1";
-
-  libsecp256k1_name =
-    if stdenv.hostPlatform.isLinux then
-      "libsecp256k1.so.0"
-    else if stdenv.hostPlatform.isDarwin then
-      "libsecp256k1.0.dylib"
-    else
-      "libsecp256k1${stdenv.hostPlatform.extensions.sharedLibrary}";
-
-  libzbar_name =
-    if stdenv.hostPlatform.isLinux then
-      "libzbar.so.0"
-    else if stdenv.hostPlatform.isDarwin then
-      "libzbar.0.dylib"
-    else
-      "libzbar${stdenv.hostPlatform.extensions.sharedLibrary}";
-
-  # Not provided in official source releases, which are what upstream signs.
-  tests = fetchFromGitHub {
-    owner = "pooler";
+  version = "4.9.0";
+
+  mwebdLibName = if stdenv.hostPlatform.isDarwin then "libmwebd.0.dylib" else "libmwebd.so.0";
+
+  src = fetchFromGitHub {
+    owner = "ltc-electrum";
     repo = "electrum-ltc";
-    rev = version;
-    sha256 = "sha256-qu72LIV07pgHqvKv+Kcw9ZmNk6IBz+4/vdJELlT5tE4=";
+    tag = version;
+    fetchSubmodules = true;
+    hash = "sha256-Wqu7Glom/OEZwyNx4J3KVLZomd39YMLrlfKBCiJSCSg=";
+  };
+
+  mwebd = buildGoModule {
+    pname = "libmwebd";
+    inherit src version;
+
+    modRoot = "contrib/mwebd";
+    # go mod vendor drops the vendored secp256k1 C sources
+    proxyVendor = true;
+    vendorHash = "sha256-fzaFA3iUJV/s+mlgQN54Mw4M2G3IFng+u7IOvNbs1F8=";
 
-    postFetch = ''
-      mv $out ./all
-      mv ./all/electrum_ltc/tests $out
+    buildPhase = ''
+      runHook preBuild
+      go build -buildmode=c-shared -ldflags="-buildid=" -o ${mwebdLibName} .
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      install -Dm755 ${mwebdLibName} $out/lib/${mwebdLibName}
+      runHook postInstall
     '';
-  };
 
+    doCheck = false;
+  };
 in
 
-python3.pkgs.buildPythonApplication {
+python3Packages.buildPythonApplication {
   pname = "electrum-ltc";
-  inherit version;
-  format = "setuptools";
+  inherit version src;
+  pyproject = true;
 
-  src = fetchurl {
-    url = "https://electrum-ltc.org/download/Electrum-LTC-${version}.tar.gz";
-    hash = "sha256-7F28cve+HD5JDK5igfkGD/NvTCfA33g+DmQJ5mwPM9Q=";
-  };
+  build-system = [ python3Packages.setuptools ];
 
-  postUnpack = ''
-    # can't symlink, tests get confused
-    cp -ar ${tests} $sourceRoot/electrum_ltc/tests
-  '';
+  nativeBuildInputs = [
+    gettext
+    python3Packages.pythonRelaxDepsHook
+  ]
+  ++ lib.optionals enableQt [ qt6.wrapQtAppsHook ];
 
-  nativeBuildInputs = lib.optionals enableQt [ qt5.wrapQtAppsHook ];
+  dontWrapQtApps = true;
 
-  propagatedBuildInputs =
-    with python3.pkgs;
+  buildInputs = lib.optional (stdenv.hostPlatform.isLinux && enableQt) qt6.qtwayland;
+
+  dependencies =
+    with python3Packages;
     [
       aiohttp
       aiohttp-socks
@@ -72,119 +79,130 @@ python3.pkgs.buildPythonApplication {
       certifi
       cryptography
       dnspython
+      electrum-aionostr
+      electrum-ecc
+      grpcio
+      jsonpatch
       jsonrpclib-pelix
-      matplotlib
       pbkdf2
       protobuf
       pysocks
       qrcode
       requests
-      scrypt
       # plugins
-      btchip-python
+      cbor2
+      ledger-bitcoin
+      pyserial
+      trezor
+    ]
+    ++ lib.optionals enablePythonEcdsa [
+      # these plugins depend on python-ecdsa, which is affected by CVE-2024-23342
+      bitbox02
       ckcc-protocol
       keepkey
-      trezor
-      distutils
     ]
     ++ lib.optionals enableQt [
-      pyqt5
+      matplotlib
+      pyqt6
       qdarkstyle
     ];
 
-  patches = [
-    # electrum-ltc attempts to pin to aiorpcX < 0.23, but nixpkgs
-    # has moved to newer versions.
-    #
-    # electrum-ltc hasn't been updated in some time, so we replicate
-    # the patch from electrum (BTC) and alter it to be usable with
-    # electrum-ltc.
-    #
-    # Similar to the BTC patch, we need to overwrite the symlink
-    # at electrum_ltc/electrum-ltc with the patched run_electrum
-    # in postPatch.
-    ./ltc-aiorpcX-version-bump.patch
-  ];
+  pythonRelaxDeps = [ "dnspython" ];
+
+  pythonRemoveDeps = lib.optionals (!enableQt) [ "qdarkstyle" ];
 
   postPatch = ''
-    # copy the patched `/run_electrum` over `/electrum/electrum`
-    # so the aiorpcx compatibility patch is used
-    cp run_electrum electrum_ltc/electrum-ltc
+    install -Dm755 ${mwebd}/lib/${mwebdLibName} ./electrum/${mwebdLibName}
 
-    # refresh stale generated code, per electrum_ltc/paymentrequest.py line 40
-    protoc --proto_path=electrum_ltc/ --python_out=electrum_ltc/ electrum_ltc/paymentrequest.proto
+    # the locale files are a submodule that only ships .po sources
+    patchShebangs contrib/locale
+    substituteInPlace contrib/locale/build_locale.sh \
+      --replace-fail "which msgfmt" "command -v msgfmt"
+    bash contrib/locale/build_locale.sh electrum/locale/locale electrum/locale/locale
+  ''
+  + lib.optionalString enableQt ''
+    substituteInPlace ./electrum/qrreader/zxing.py \
+      --replace-fail "LIBNAMES = (" "LIBNAMES = ('${lib.getLib zxing-cpp}/lib/libZXing${stdenv.hostPlatform.extensions.sharedLibrary}',"
   '';
 
-  preBuild = ''
-    sed -i 's,usr_share = .*,usr_share = "'$out'/share",g' setup.py
-    substituteInPlace ./electrum_ltc/ecc_fast.py \
-      --replace ${libsecp256k1_name} ${secp256k1}/lib/libsecp256k1${stdenv.hostPlatform.extensions.sharedLibrary}
+  postInstall = ''
+    install -Dm755 ${mwebd}/lib/${mwebdLibName} $out/${python3Packages.python.sitePackages}/electrum/${mwebdLibName}
   ''
-  + (
-    if enableQt then
-      ''
-        substituteInPlace ./electrum_ltc/qrscanner.py \
-          --replace ${libzbar_name} ${zbar.lib}/lib/libzbar${stdenv.hostPlatform.extensions.sharedLibrary}
-      ''
-    else
-      ''
-        sed -i '/qdarkstyle/d' contrib/requirements/requirements.txt
-      ''
-  );
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    # Despite setting usr_share above, these files are installed under
-    # $out/nix ...
-    mv $out/${python3.sitePackages}/nix/store"/"*/share $out
-    rm -rf $out/${python3.sitePackages}/nix
-
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace $out/share/applications/electrum-ltc.desktop \
-      --replace 'Exec=sh -c "PATH=\"\\$HOME/.local/bin:\\$PATH\"; electrum-ltc %u"' \
-                "Exec=$out/bin/electrum-ltc %u" \
-      --replace 'Exec=sh -c "PATH=\"\\$HOME/.local/bin:\\$PATH\"; electrum-ltc --testnet %u"' \
-                "Exec=$out/bin/electrum-ltc --testnet %u"
-
+      --replace-fail "Exec=electrum-ltc %u" "Exec=$out/bin/electrum-ltc %u" \
+      --replace-fail "Exec=electrum-ltc --testnet %u" "Exec=$out/bin/electrum-ltc --testnet %u"
   '';
 
-  postFixup = lib.optionalString enableQt ''
-    wrapQtApp $out/bin/electrum-ltc
+  preFixup = lib.optionalString enableQt ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-    pyaes
-    pycryptodomex
-  ];
-  buildInputs = lib.optional stdenv.hostPlatform.isLinux qt5.qtwayland;
-
-  enabledTestPaths = [ "electrum_ltc/tests" ];
-
-  disabledTests = [
-    "test_loop" # test tries to bind 127.0.0.1 causing permission error
-    "test_is_ip_address" # fails spuriously https://github.com/spesmilo/electrum/issues/7307
-    # electrum_ltc.lnutil.RemoteMisbehaving: received commitment_signed without pending changes
-    "test_reestablish_replay_messages_rev_then_sig"
-    "test_reestablish_replay_messages_sig_then_rev"
-    # stuck on hydra
-    "test_reestablish_with_old_state"
+  passthru = {
+    inherit mwebd;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "mwebd"
+      ];
+    };
+  };
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      pyaes
+      pycryptodomex
+      pytestCheckHook
+    ]
+    ++ [
+      # avoid homeless-shelter error in tests
+      writableTmpDirAsHomeHook
+    ];
+
+  # The rest of the fork's test suite still uses Bitcoin addresses and units
+  # and fails on Litecoin.
+  enabledTestPaths = [
+    "tests/plugins/test_revealer.py"
+    "tests/test_address_synchronizer.py"
+    "tests/test_blockchain.py"
+    "tests/test_callbackmgr.py"
+    "tests/test_contacts.py"
+    "tests/test_fee_policy.py"
+    "tests/test_i18n.py"
+    "tests/test_jsondb.py"
+    "tests/test_lnhtlc.py"
+    "tests/test_lnpeermgr.py"
+    "tests/test_lnrouter.py"
+    "tests/test_lntransport.py"
+    "tests/test_lnurl.py"
   ];
 
   postCheck = ''
     $out/bin/electrum-ltc help >/dev/null
+    ${python3Packages.python.interpreter} -c 'from electrum.mwebd import scrypt; scrypt(b"test")'
+  ''
+  + lib.optionalString enableQt ''
+    ${python3Packages.python.interpreter} -c 'from electrum.qrreader import get_qr_reader; get_qr_reader()'
   '';
 
   meta = {
-    description = "Lightweight Litecoin Client";
-    mainProgram = "electrum-ltc";
+    description = "Lightweight Litecoin client";
     longDescription = ''
       Electrum-LTC is a simple, but powerful Litecoin wallet. A unique secret
-      phrase (or “seed”) leaves intruders stranded and your peace of mind
+      phrase (or "seed") leaves intruders stranded and your peace of mind
       intact. Keep it on paper, or in your head... and never worry about losing
       your litecoins to theft or hardware failure.
     '';
-    homepage = "https://electrum-ltc.org/";
+    homepage = "https://ltc-electrum.github.io/";
+    downloadPage = "https://github.com/ltc-electrum/electrum-ltc/releases";
+    changelog = "https://github.com/ltc-electrum/electrum-ltc/blob/master/RELEASE-NOTES";
     license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ bbjubjub ];
+    platforms = lib.platforms.unix;
+    mainProgram = "electrum-ltc";
+    maintainers = with lib.maintainers; [
+      bbjubjub
+      surfaceflinger
+    ];
   };
 }
