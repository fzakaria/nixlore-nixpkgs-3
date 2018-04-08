From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] wip
Date: Sun, 08 Apr 2018 23:55:44 +0000
Message-ID: <38624.patch.16ccc784d58e@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624/commits/16ccc784d58e606af807dea70a2b84885d78ef60
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../CarbonHeaders/full.nix                    | 15 ++++++
 .../Security/libsecurity_authorization.nix    | 26 +++++++++
 .../Security/libsecurity_comcryption.nix      | 11 ++++
 .../Security/libsecurity_cryptkit.nix         | 15 ++++++
 .../Security/libsecurity_transform.nix        | 24 +++++++++
 .../darwin/apple-source-releases/default.nix  | 16 +++++-
 .../libsecurity_cdsa_client/default.nix       |  6 ++-
 .../libsecurity_cdsa_plugin/default.nix       |  4 ++
 .../libsecurity_cms/default.nix               | 34 ++++++++++++
 .../libsecurity_codesigning/default.nix       |  6 ++-
 .../libsecurity_comcryption/default.nix       |  5 ++
 .../libsecurity_cssm/GNUmakefile              | 11 ----
 .../libsecurity_cssm/default.nix              | 26 +++++++--
 .../libsecurity_keychain/default.nix          | 13 ++++-
 .../libsecurity_mds/default.nix               |  3 ++
 .../libsecurity_smime/default.nix             | 28 ++++++++++
 .../libsecurity_ssl/default.nix               | 19 +++++++
 .../os-specific/darwin/darling/corecrypto.nix | 37 +++++++++++++
 .../darwin/security-tool/GNUmakefile          | 14 -----
 .../darwin/security-tool/default.nix          | 53 +++++++------------
 pkgs/top-level/darwin-packages.nix            | 29 ++++++++--
 21 files changed, 322 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/CarbonHeaders/full.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_authorization.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_comcryption.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_cryptkit.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_transform.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libsecurity_cms/default.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libsecurity_comcryption/default.nix
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/libsecurity_cssm/GNUmakefile
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libsecurity_smime/default.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libsecurity_ssl/default.nix
 create mode 100644 pkgs/os-specific/darwin/darling/corecrypto.nix
 delete mode 100644 pkgs/os-specific/darwin/security-tool/GNUmakefile

diff --git a/pkgs/os-specific/darwin/apple-source-releases/CarbonHeaders/full.nix b/pkgs/os-specific/darwin/apple-source-releases/CarbonHeaders/full.nix
new file mode 100644
index 000000000000..6d3e13dbd575
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/CarbonHeaders/full.nix
@@ -0,0 +1,15 @@
+{ stdenv, appleDerivation }:
+
+appleDerivation {
+  phases = [ "unpackPhase" "installPhase" ];
+
+  installPhase = ''
+    mkdir -p $out/include
+    cp MacTypes.h          $out/include
+    cp ConditionalMacros.h $out/include
+    cp MacErrors.h $out/include
+
+    substituteInPlace $out/include/MacTypes.h \
+      --replace "CarbonCore/" ""
+  '';
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_authorization.nix b/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_authorization.nix
new file mode 100644
index 000000000000..790715f33090
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_authorization.nix
@@ -0,0 +1,26 @@
+{appleDerivation, xcbuild, osx_private_sdk, apple_sdk, libsecurity_cssm}:
+appleDerivation {
+  name = "libsecurity_authorization";
+  buildInputs = [xcbuild libsecurity_cssm];
+  postUnpack = "sourceRoot=\${sourceRoot}/libsecurity_authorization";
+  NIX_CFLAGS_COMPILE = "-I../sec -Iinclude";
+  patchPhase = ''
+    cp lib/*.h ../sec/Security
+
+    # private headers
+    mkdir -p include/CoreFoundation
+    cp ${osx_private_sdk.src}/PrivateSDK10.10.sparse.sdk/System/Library/Frameworks/CoreFoundation.framework/PrivateHeaders/CFXPCBridge.h include/CoreFoundation
+    mkdir -p include/xpc
+    cp ${apple_sdk.sdk}/include/xpc/* include/xpc
+    cp ${osx_private_sdk}/include/xpc/private.h include/xpc
+  '';
+  installPhase = ''
+    # have no idea why it's called libsecurityd
+    install -D Products/Release/libsecurityd.a $out/lib/libsecurity_utilities.a
+
+    mkdir -p $out/include/security_utilities
+    cp -r Products/Release/derived_src/security_utilities $out/include/security_utilities
+    cp lib/*.h $out/include/security_utilities
+    ln -s $out/include/security_utilities $out/include/Security
+  '';
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_comcryption.nix b/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_comcryption.nix
new file mode 100644
index 000000000000..fbbb817550c9
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_comcryption.nix
@@ -0,0 +1,11 @@
+{appleDerivation, xcbuild}:
+appleDerivation {
+  name = "libsecurity_comcryption";
+  buildInputs = [xcbuild];
+  postUnpack = "sourceRoot=\${sourceRoot}/libsecurity_comcryption";
+  installPhase = ''
+    mkdir -p $out/lib $out/include/security_comcryption
+    cp Products/Release/ComCryption.a $out/lib/libComCryption.a
+    cp lib/*.h $out/include/security_comcryption
+  '';
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_cryptkit.nix b/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_cryptkit.nix
new file mode 100644
index 000000000000..beb1d5e92a2e
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_cryptkit.nix
@@ -0,0 +1,15 @@
+{appleDerivation, xcbuild, libsecurity_cssm, libsecurity_asn1}:
+appleDerivation {
+  name = "libsecurity_cryptkit";
+  buildInputs = [xcbuild libsecurity_cssm libsecurity_asn1];
+  postUnpack = "sourceRoot=\${sourceRoot}/libsecurity_cryptkit";
+  patchPhase = ''
+    rm ../include/security_asn1
+  '';
+  NIX_CFLAGS_COMPILE = "-I../sec";
+  installPhase = ''
+    mkdir -p $out/lib $out/include/security_cryptkit
+    cp Products/Release/CryptKit.a $out/lib/libCryptKit.a
+    cp lib/*.h $out/include/security_cryptkit
+  '';
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_transform.nix b/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_transform.nix
new file mode 100644
index 000000000000..3561f1c8e7d3
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/Security/libsecurity_transform.nix
@@ -0,0 +1,24 @@
+{ appleDerivation, xcbuild, apple_sdk, osx_private_sdk, libsecurity_keychain
+, xnu, libsecurity_cssm, corecrypto, zlib }:
+appleDerivation {
+  name = "libsecurity_transform";
+  buildInputs = [ xcbuild libsecurity_keychain libsecurity_cssm
+                  corecrypto apple_sdk.frameworks.CoreServices
+                  zlib ];
+  postUnpack = "sourceRoot=\${sourceRoot}/libsecurity_transform";
+  NIX_CFLAGS_COMPILE = "-Iinclude -Wno-error -framework CoreServices";
+  NIX_LDFLAGS = "-framework CoreServices";
+  preBuild = ''
+    mkdir -p include/xpc
+    cp ${apple_sdk.sdk}/include/xpc/* include/xpc
+    cp ${osx_private_sdk}/include/xpc/private.h include/xpc
+    mkdir -p include/Security
+    cp lib/*.h include/Security
+  '';
+  patchPhase = ''
+    substituteInPlace libsecurity_transform.xcodeproj/project.pbxproj \
+      --replace \
+		    "{isa = PBXFileReference; explicitFileType = archive.ar; path = libsecurity_transform.a; sourceTree = BUILT_PRODUCTS_DIR; };" \
+		    "{isa = PBXFileReference; explicitFileType = compiled.mach-o.dylib; path = libsecurity_transform.dylib; sourceTree = BUILT_PRODUCTS_DIR; };"
+  '';
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 6019c20dd409..3de5ebe0e6f0 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -101,6 +101,7 @@ let
       libsecurity_cdsa_plugin    = "55001";
       libsecurity_cdsa_utilities = "55006";
       libsecurity_cdsa_utils     = "55000";
+      libsecurity_cms            = "55002.2";
       libsecurity_codesigning    = "55037.15";
       libsecurity_cssm           = "55005.5";
       libsecurity_filedb         = "55016.1";
@@ -109,7 +110,9 @@ let
       libsecurity_ocspd          = "55010";
       libsecurity_pkcs12         = "55000";
       libsecurity_sd_cspdl       = "55003";
+      libsecurity_smime          = "55004.3";
       libsecurity_utilities      = "55030.3";
+      libsecurity_ssl            = "55003";
       libsecurityd               = "55004";
     };
     "osx-10.7.4" = {
@@ -200,6 +203,7 @@ let
     bootstrap_cmds  = applePackage "bootstrap_cmds"    "dev-tools-7.0"   "1v5dv2q3af1xwj5kz0a5g54fd5dm6j4c9dd2g66n4kc44ixyrhp3" {};
     bsdmake         = applePackage "bsdmake"           "dev-tools-3.2.6" "11a9kkhz5bfgi1i8kpdkis78lhc6b5vxmhd598fcdgra1jw4iac2" {};
     CarbonHeaders   = applePackage "CarbonHeaders"     "osx-10.6.2"      "1zam29847cxr6y9rnl76zqmkbac53nx0szmqm9w5p469a6wzjqar" {};
+    CarbonHeaders-full   = applePackage "CarbonHeaders/full.nix" "osx-10.6.2" "1zam29847cxr6y9rnl76zqmkbac53nx0szmqm9w5p469a6wzjqar" {};
     CF              = applePackage "CF"                "osx-10.10.5"     "07f5psjxi7wyd13ci4x83ya5hy6p69sjfqcpp2mmxdlhd8yzkf74" {};
     CommonCrypto    = applePackage "CommonCrypto"      "osx-10.11.6"     "0vllfpb8f4f97wj2vpdd7w5k9ibnsbr6ff1zslpp6q323h01n25y" {};
     configd         = applePackage "configd"           "osx-10.8.5"      "1gxakahk8gallf16xmhxhprdxkh3prrmzxnmxfvj0slr0939mmr2" {};
@@ -237,7 +241,6 @@ let
     objc4           = applePackage "objc4"             "osx-10.11.6"     "00b7vbgxni8frrqyi69b4njjihlwydzjd9zj9x4z5dbx8jabkvrj" {};
     ppp             = applePackage "ppp"               "osx-10.11.6"     "1dql6r1v0vbcs04958nn2i6p31yfsxyy51jca63bm5mf0gxalk3f" {};
     removefile      = applePackage "removefile"        "osx-10.11.6"     "1b6r74ry3k01kypvlaclf33fha15pcm0kzx9zrymlg66wg0s0i3r" {};
-    Security        = applePackage "Security"          "osx-10.9.5"      "1nv0dczf67dhk17hscx52izgdcyacgyy12ag0jh6nl5hmfzsn8yy" {};
     xnu             = applePackage "xnu"               "osx-10.11.6"     "0yhziq4dqqcbjpf6vyqn8xhwva2zb525gndkx8cp8alzwp76jnr9" {};
     Librpcsvc       = applePackage "Librpcsvc"         "osx-10.11.6"     "1zwfwcl9irxl1dlnf2b4v30vdybp0p0r6n6g1pd14zbdci1jcg2k" {};
     adv_cmds        = applePackage "adv_cmds/xcode.nix" "osx-10.11.6"    "12gbv35i09aij9g90p6b3x2f3ramw43qcb2gjrg8lzkzmwvcyw9q" {};
@@ -248,7 +251,14 @@ let
     shell_cmds      = applePackage "shell_cmds"        "osx-10.11.6"     "0084k271v66h4jqp7q7rmjvv7w4mvhx3aq860qs8jbd30canm86n" {};
     system_cmds     = applePackage "system_cmds"       "osx-10.11.6"     "1h46j2c5v02pkv5d9fyv6cpgyg0lczvwicrx6r9s210cl03l77jl" {};
 
+    Security        = applePackage "Security"          "osx-10.9.5"      "1nv0dczf67dhk17hscx52izgdcyacgyy12ag0jh6nl5hmfzsn8yy" {};
+    libsecurity_authorization = applePackage "Security/libsecurity_authorization.nix" "osx-10.9.5" "1nv0dczf67dhk17hscx52izgdcyacgyy12ag0jh6nl5hmfzsn8yy" {};
+    libsecurity_comcryption = applePackage "Security/libsecurity_comcryption.nix" "osx-10.9.5" "1nv0dczf67dhk17hscx52izgdcyacgyy12ag0jh6nl5hmfzsn8yy" {};
+    libsecurity_cryptkit = applePackage "Security/libsecurity_cryptkit.nix" "osx-10.9.5" "1nv0dczf67dhk17hscx52izgdcyacgyy12ag0jh6nl5hmfzsn8yy" {};
+    libsecurity_transform = applePackage "Security/libsecurity_transform.nix" "osx-10.9.5" "1nv0dczf67dhk17hscx52izgdcyacgyy12ag0jh6nl5hmfzsn8yy" {};
+
     security_systemkeychain = applePackage "security_systemkeychain" "osx-10.10.5" "0xviskdgxsail15npi0billyiysvljlmg38mmhnr7qi4ymnnjr90" {};
+    libsecurity_smime          = applePackage "libsecurity_smime"          "osx-10.7.5" "05kf2yy995nsw0iwhm5p03jw6d0lvlpfpv2dfb1qpp1hd4kx6vay" {};
 
     libsecurity_apple_csp      = libsecPackage "libsecurity_apple_csp"      "osx-10.7.5" "1ngyn1ik27n4x981px3kfd1z1n8zx7r5w812b6qfjpy5nw4h746w" {};
     libsecurity_apple_cspdl    = libsecPackage "libsecurity_apple_cspdl"    "osx-10.7.5" "1svqa5fhw7p7njzf8bzg7zgc5776aqjhdbnlhpwmr5hmz5i0x8r7" {};
@@ -260,8 +270,9 @@ let
     libsecurity_cdsa_plugin    = libsecPackage "libsecurity_cdsa_plugin"    "osx-10.7.5" "0ifmx85rs51i7zjm015s8kc2dqyrlvbr39lw9xzxgd2ds33i4lfj" {};
     libsecurity_cdsa_utilities = libsecPackage "libsecurity_cdsa_utilities" "osx-10.7.5" "1kzsl0prvfa8a0m3j3pcxq06aix1csgayd3lzx27iqg84c8mhzan" {};
     libsecurity_cdsa_utils     = libsecPackage "libsecurity_cdsa_utils"     "osx-10.7.5" "0q55jizav6n0lkj7lcmcr2mjdhnbnnn525fa9ipwgvzbspihw0g6" {};
+    libsecurity_cms           = applePackage "libsecurity_cms"    "osx-10.7.5" "0gjy3hh8i7rwi3hraa35k7sd7ik7qrdg433cd3gddjmvhmbqpqfx" {};
     libsecurity_codesigning    = libsecPackage "libsecurity_codesigning"    "osx-10.7.5" "0vf5nj2g383b4hknlp51qll5pm8z4qbf56dnc16n3wm8gj82iasy" {};
-    libsecurity_cssm           = libsecPackage "libsecurity_cssm"           "osx-10.7.5" "0l6ia533bhr8kqp2wa712bnzzzisif3kbn7h3bzzf4nps4wmwzn4" {};
+    libsecurity_cssm           = applePackage  "libsecurity_cssm"           "osx-10.7.5" "0l6ia533bhr8kqp2wa712bnzzzisif3kbn7h3bzzf4nps4wmwzn4" {};
     libsecurity_filedb         = libsecPackage "libsecurity_filedb"         "osx-10.7.5" "1r0ik95xapdl6l2lhd079vpq41jjgshz2hqb8490gpy5wyc49cxb" {};
     libsecurity_keychain       = libsecPackage "libsecurity_keychain"       "osx-10.7.5" "15wf2slcgyns61kk7jndgm9h22vidyphh9x15x8viyprra9bkhja" {};
     libsecurity_mds            = libsecPackage "libsecurity_mds"            "osx-10.7.5" "0vin5hnzvkx2rdzaaj2gxmx38amxlyh6j24a8gc22y09d74p5lzs" {};
@@ -269,6 +280,7 @@ let
     libsecurity_pkcs12         = libsecPackage "libsecurity_pkcs12"         "osx-10.7.5" "1yq8p2sp39q40fxshb256b7jn9lvmpymgpm8yz9kqrf980xddgsg" {};
     libsecurity_sd_cspdl       = libsecPackage "libsecurity_sd_cspdl"       "osx-10.7.5" "10v76xycfnvz1n0zqfbwn3yh4w880lbssqhkn23iim3ihxgm5pbd" {};
     libsecurity_utilities      = libsecPackage "libsecurity_utilities"      "osx-10.7.5" "0ayycfy9jm0n0c7ih9f3m69ynh8hs80v8yicq47aa1h9wclbxg8r" {};
+    libsecurity_ssl            = applePackage  "libsecurity_ssl"            "osx-10.7.5" "1fd6l4aj9bmkn463dcsxyf4s90rxd0qs013gj2hhxs5si0b104pk" {};
     libsecurityd               = libsecPackage "libsecurityd"               "osx-10.7.5" "1ywm2qj8l7rhaxy5biwxsyavd0d09d4bzchm03nlvwl313p2747x" {};
     security_dotmac_tp         = libsecPackage "security_dotmac_tp"         "osx-10.9.5" "1l4fi9qhrghj0pkvywi8da22bh06c5bv3l40a621b5g258na50pl" {};
   };
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cdsa_client/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cdsa_client/default.nix
index 2ecad568bf7e..980bb0ed20ce 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cdsa_client/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cdsa_client/default.nix
@@ -1,8 +1,12 @@
-{ appleDerivation, libsecurity_cdsa_utilities, libsecurity_utilities, libsecurityd }:
+{ appleDerivation, libsecurity_cdsa_utilities, libsecurity_utilities, libsecurityd, osx_private_sdk }:
 appleDerivation {
   buildInputs = [
     libsecurity_utilities
     libsecurity_cdsa_utilities
     libsecurityd
   ];
+  postInstall = ''
+    mkdir -p $out/include/Security
+    cp -Lf ${osx_private_sdk.src}/PrivateSDK10.10.sparse.sdk/System/Library/Frameworks/Security.framework/PrivateHeaders/mdspriv.h $out/include/Security
+  '';
 }
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cdsa_plugin/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cdsa_plugin/default.nix
index b2dbb75f2971..88d16205be76 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cdsa_plugin/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cdsa_plugin/default.nix
@@ -8,6 +8,10 @@ appleDerivation {
   patchPhase = ''
     unpackFile ${libsecurity_cssm.src}
     cp libsecurity_cssm*/lib/cssm{dli,aci,cli,cspi,tpi}.h lib
+    # cp libsecurity_cssm*/lib/*.h lib
+    substituteInPlace lib/cssmconfig.h --replace \
+      '<CoreServices/../Frameworks/CarbonCore.framework/Headers/ConditionalMacros.h>' \
+      '"ConditionalMacros.h"'
   '';
   preBuild = ''
     perl lib/generator.pl lib lib/generator.cfg lib lib || exit 1
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cms/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cms/default.nix
new file mode 100644
index 000000000000..bdd98d58ccb6
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cms/default.nix
@@ -0,0 +1,34 @@
+{ appleDerivation, libsecurity_cssm, libsecurity_smime, libsecurity_asn1
+, libsecurity_keychain, xcbuild, Security, CarbonHeaders-full }:
+appleDerivation {
+  buildInputs = [ xcbuild libsecurity_cssm libsecurity_asn1 libsecurity_keychain ];
+  NIX_CFLAGS_COMPILE = "-I.";
+  preBuild = ''
+    # break recursive issue
+    # libsecurity_cms needs libsecurity_smime but libsecurity_smime needs libsecurity_cms
+    mkdir Security
+    unpackFile ${libsecurity_smime.src}
+    cp -f libsecurity_smime-*/lib/*.h Security
+    ln -s Security security_smime
+  '';
+  patchPhase = ''
+    for f in lib/CMSUtils.cpp lib/CMSDecoder.cpp lib/CMSEncoder.cpp
+    do substituteInPlace $f \
+         --replace \
+         'CoreServices/../Frameworks/CarbonCore.framework/Headers/MacErrors.h' \
+         '${CarbonHeaders-full}/include/MacErrors.h'
+    done
+  '';
+  installPhase = ''
+    mkdir -p $out/Library/Frameworks
+    cp -r Products/security_cms.framework $out/Library/Frameworks
+    mkdir -p $out/Library/Frameworks/security_cms.framework/Versions/Current
+    cp Products/security_cms $out/Library/Frameworks/security_cms.framework/Versions/Current
+    cp Products/security_cms_debug_debug $out/Library/Frameworks/security_cms.framework/Versions/Current/security_cms_debug
+    mkdir -p $out/Library/Frameworks/security_cms.framework/Headers
+    cp lib/*.h $out/Library/Frameworks/security_cms.framework/Headers
+    mkdir -p $out/include
+    ln -s $out/Library/Frameworks/security_cms.framework/Headers $out/include/security_cms
+    ln -s $out/include/security_cms $out/include/Security
+  '';
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_codesigning/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_codesigning/default.nix
index 2a05855bd521..0f5a199b8602 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_codesigning/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_codesigning/default.nix
@@ -7,7 +7,7 @@ appleDerivation {
   NIX_CFLAGS_COMPILE = "-Iinclude -I${xnu}/Library/Frameworks/System.framework/Headers";
   patchPhase = ''
     substituteInPlace lib/policydb.cpp \
-      --replace "new MutableDictionary::MutableDictionary()" NULL
+      --replace "new MutableDictionary::MutableDictionary()" "new MutableDictionary()"
     substituteInPlace lib/xpcengine.h \
       --replace "#include <xpc/private.h>" ""
     substituteInPlace lib/policyengine.cpp \
@@ -30,4 +30,8 @@ appleDerivation {
     sed -i '1i #define bool int' lib/security_codesigning.d
     dtrace -h -C -s lib/security_codesigning.d -o codesigning_dtrace.h
   '';
+
+  postInstall = ''
+    ln -s $out/include/security_codesigning $out/include/Security
+  '';
 }
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_comcryption/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_comcryption/default.nix
new file mode 100644
index 000000000000..30e0b08c6830
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_comcryption/default.nix
@@ -0,0 +1,5 @@
+{appleDerivation}:
+
+appleDerivation {
+  buildInputs = 
+}
\ No newline at end of file
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cssm/GNUmakefile b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cssm/GNUmakefile
deleted file mode 100644
index c7835aaa9b02..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cssm/GNUmakefile
+++ /dev/null
@@ -1,11 +0,0 @@
-include $(GNUSTEP_MAKEFILES)/common.make
-
-LIBRARY_NAME = security_cssm
-
-security_cssm_HEADER_FILES = $(notdir $(wildcard lib/*.h))
-security_cssm_HEADER_FILES_DIR = lib
-
-security_cssm_CC_FILES = $(wildcard lib/*.cpp)
-security_cssm_C_FILES = $(wildcard lib/*.c)
-
-include $(GNUSTEP_MAKEFILES)/library.make
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cssm/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cssm/default.nix
index 053dea134c72..0637ba1734bb 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cssm/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_cssm/default.nix
@@ -1,4 +1,7 @@
-{ appleDerivation, libsecurity_cdsa_client, libsecurity_cdsa_plugin, libsecurity_cdsa_utilities, libsecurity_codesigning, libsecurity_utilities, perl }:
+{ appleDerivation, libsecurity_cdsa_client, libsecurity_cdsa_plugin
+, libsecurity_cdsa_utilities, libsecurity_codesigning
+, libsecurity_utilities, perl, libsecurity_apple_csp
+, xcbuild, Security}:
 appleDerivation {
   buildInputs = [
     libsecurity_utilities
@@ -6,9 +9,24 @@ appleDerivation {
     libsecurity_cdsa_client
     perl
     libsecurity_cdsa_plugin
+    xcbuild
+    libsecurity_codesigning
   ];
+  NIX_CFLAGS_COMPILE = "-I.";
   preBuild = ''
-    mkdir derived_src
-    perl lib/generator.pl lib lib/generator.cfg derived_src
+    ln -s ${Security}/Library/Frameworks/Security.framework/Headers Security
   '';
-}
\ No newline at end of file
+  patchPhase = ''
+    substituteInPlace lib/cssmconfig.h \
+      --replace CoreServices/../Frameworks/CarbonCore.framework/Headers/ConditionalMacros.h ConditionalMacros.h
+  '';
+  installPhase = ''
+    mkdir -p $out/Library/Frameworks
+    cp -r Products/security_cssm.framework $out/Library/Frameworks
+    mkdir -p $out/Library/Frameworks/security_cssm.framework/Versions/Current
+    cp Products/security_cssm $out/Library/Frameworks/security_cssm.framework/Versions/Current
+    cp Products/security_cssm_debug_debug $out/Library/Frameworks/security_cssm.framework/Versions/Current/security_cssm_debug
+    mkdir -p $out/include/Security
+    cp lib/*.h $out/include/Security
+  '';
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_keychain/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_keychain/default.nix
index 06137879410d..f3d17855bb7f 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_keychain/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_keychain/default.nix
@@ -1,4 +1,8 @@
-{ CF, Security, appleDerivation, apple_sdk, libsecurity_asn1, libsecurity_cdsa_client, libsecurity_cdsa_utilities, libsecurity_cdsa_utils, libsecurity_ocspd, libsecurity_pkcs12, libsecurity_utilities, libsecurityd, openssl, osx_private_sdk, security_dotmac_tp }:
+{ CF, Security, appleDerivation, apple_sdk, libsecurity_asn1
+, libsecurity_cdsa_client, libsecurity_cdsa_utilities
+, libsecurity_cdsa_utils, libsecurity_ocspd, libsecurity_pkcs12
+, libsecurity_utilities, libsecurityd, openssl, libsecurity_mds
+, osx_private_sdk, security_dotmac_tp, CarbonHeaders-full }:
 appleDerivation {
   buildInputs = [
     libsecurity_utilities
@@ -13,6 +17,7 @@ appleDerivation {
     libsecurity_ocspd
     security_dotmac_tp
   ];
+  propagatedBuildInputs = [ libsecurity_mds ];
   patchPhase = ''
     substituteInPlace lib/Keychains.cpp --replace DLDbListCFPref.h DLDBListCFPref.h
 
@@ -29,7 +34,7 @@ appleDerivation {
 
     substituteInPlace lib/Keychains.cpp --replace \
       '<CoreServices/../Frameworks/CarbonCore.framework/Headers/MacErrors.h>' \
-      '"${apple_sdk.sdk}/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/CarbonCore.framework/Versions/A/Headers/MacErrors.h"'
+      '"${CarbonHeaders-full}/include/MacErrors.h"'
 
     substituteInPlace lib/CertificateValues.cpp --replace \
       '#include <Security/SecCertificatePriv.h>' ""
@@ -44,4 +49,8 @@ appleDerivation {
       'CoreFoundation/CFNotificationCenter.h' \
       '${apple_sdk.sdk}/Library/Frameworks/CoreFoundation.framework/Versions/A/Headers/CFNotificationCenter.h'
   '';
+
+  postInstall = ''
+    ln -s $out/include/security_keychain $out/include/Security
+  '';
 }
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_mds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_mds/default.nix
index cd691f71e95f..00d75ed38751 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_mds/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_mds/default.nix
@@ -8,4 +8,7 @@ appleDerivation {
     libsecurity_cdsa_client
     libsecurityd
   ];
+  postInstall = ''
+    ln -s $out/include/security_mds $out/include/Security
+  '';
 }
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_smime/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_smime/default.nix
new file mode 100644
index 000000000000..43459d46aec5
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_smime/default.nix
@@ -0,0 +1,28 @@
+{ appleDerivation, xcbuild, libsecurity_keychain, libsecurity_asn1
+, libsecurity_cssm, apple_sdk, osx_private_sdk, libsecurity_mds
+, xnu, libsecurity_codesigning, libsecurity_authorization, libsecurity_cms
+, libsecurity_ssl, CarbonHeaders-full, corecrypto }:
+
+appleDerivation {
+  buildInputs = [ xcbuild libsecurity_keychain libsecurity_asn1
+                  libsecurity_cssm libsecurity_mds libsecurity_codesigning
+                  libsecurity_authorization libsecurity_cms libsecurity_ssl
+                  corecrypto ];
+  NIX_CFLAGS_COMPILE = "-Iinclude";
+  patchPhase = ''
+    mkdir -p include/xpc
+    cp ${apple_sdk.sdk}/include/xpc/* include/xpc
+    cp ${osx_private_sdk}/include/xpc/private.h include/xpc
+
+    substituteInPlace lib/cmssigdata.c \
+      --replace "CCRandomRef kCCRandomDevRandom" "const CCRandomRef kCCRandomDevRandom"
+
+    for f in lib/tsaSupport.c lib/cmsutil.c lib/cmssiginfo.c lib/cmsencode.c \
+             lib/cmscinfo.c lib/cert.c
+    do substituteInPlace $f \
+         --replace \
+         'CoreServices/../Frameworks/CarbonCore.framework/Headers/MacErrors.h' \
+         '${CarbonHeaders-full}/include/MacErrors.h'
+    done
+  '';
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsecurity_ssl/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_ssl/default.nix
new file mode 100644
index 000000000000..ea0c44147055
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsecurity_ssl/default.nix
@@ -0,0 +1,19 @@
+{ appleDerivation, xcbuild, libsecurity_keychain, libsecurity_cssm, apple_sdk
+, CarbonHeaders-full, libsecurity_utilities, libsecurity_asn1
+, libsecurity_mds, libsecurity_codesigning, libsecurity_authorization
+, libsecurity_cms }:
+appleDerivation {
+  buildInputs = [ xcbuild libsecurity_keychain libsecurity_cssm
+                  libsecurity_utilities libsecurity_asn1
+                  libsecurity_mds libsecurity_codesigning
+                  libsecurity_authorization libsecurity_cms ];
+  patchPhase = ''
+    for f in lib/ssl.h lib/tls_hmac.c lib/sslTransport.c lib/symCipher.c \
+             lib/sslKeychain.c lib/sslMemory.c lib/sslContext.c
+    do substituteInPlace $f \
+         --replace \
+         'CoreServices/../Frameworks/CarbonCore.framework/Headers/MacErrors.h' \
+         '${CarbonHeaders-full}/include/MacErrors.h'
+    done
+  '';
+}
diff --git a/pkgs/os-specific/darwin/darling/corecrypto.nix b/pkgs/os-specific/darwin/darling/corecrypto.nix
new file mode 100644
index 000000000000..a7e0af259397
--- /dev/null
+++ b/pkgs/os-specific/darwin/darling/corecrypto.nix
@@ -0,0 +1,37 @@
+{stdenv, lib, fetchFromGitHub, cmake, bison, flex}:
+
+stdenv.mkDerivation rec {
+  pname = "darling-corecrypto";
+  name = pname;
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "darlinghq";
+    rev = "4dd1c763a651ad63a0e5365fbc6687e843221049";
+    sha256 = "0f88xi8494zd0p3s6nkjl22ycinvcsr0chbcmlbdnpwwilhgxdq1";
+  };
+
+  # buildInputs = [ cmake ];
+
+  buildPhase = ''
+    for f in src/*.c; do
+      cc -c $f -Iinclude -o ''${f%.c}.o
+    done
+    cc -dynamiclib -flat_namespace src/*.o -o libcorecrypto.dylib
+    ar -cvq libcorecrypto.a src/*.o
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r include $out
+    mkdir -p $out/lib
+    cp libcorecrypto.* $out/lib
+  '';
+
+  meta = with lib; {
+    maintainers = with maintainers; [ matthewbauer ];
+    license = licenses.gpl3;
+    description = "CoreCrypto reimplementation under GPL-3";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/os-specific/darwin/security-tool/GNUmakefile b/pkgs/os-specific/darwin/security-tool/GNUmakefile
deleted file mode 100644
index ae25f6a67c02..000000000000
--- a/pkgs/os-specific/darwin/security-tool/GNUmakefile
+++ /dev/null
@@ -1,14 +0,0 @@
-include $(GNUSTEP_MAKEFILES)/common.make
-
-TOOL_NAME = security
-security_C_FILES = $(wildcard *.c)
-security_CC_FILES = $(wildcard *.cpp)
-
-security_LDFLAGS = \
-	-lsecurity_cdsa_utilities -lsecurity_cdsa_utils -lsecurity_keychain -lsecurity_cssm \
-	-lsecurity_cdsa_client -lsecurity_utilities -lsecurity_asn1 -lsecurity_mds \
-	-lsecurity_cdsa_plugin -lsecurity_pkcs12 -lsecurity_apple_csp -lsecurity_apple_cspdl \
-	-lsecurity_apple_file_dl -lsecurity_apple_x509_cl -lsecurity_apple_x509_tp \
-	-lsecurity_sd_cspdl -lsecurity_filedb -lsecurityd -framework Security -framework PCSC
-
-include $(GNUSTEP_MAKEFILES)/tool.make
diff --git a/pkgs/os-specific/darwin/security-tool/default.nix b/pkgs/os-specific/darwin/security-tool/default.nix
index 2b8c7718aee8..13b17bfe1c5f 100644
--- a/pkgs/os-specific/darwin/security-tool/default.nix
+++ b/pkgs/os-specific/darwin/security-tool/default.nix
@@ -1,10 +1,14 @@
-{ CoreServices, Foundation, PCSC, Security, GSS, Kerberos, makeWrapper, apple_sdk,
-fetchurl, gnustep, libobjc, libsecurity_apple_csp, libsecurity_apple_cspdl,
-libsecurity_apple_file_dl, libsecurity_apple_x509_cl, libsecurity_apple_x509_tp,
-libsecurity_asn1, libsecurity_cdsa_client, libsecurity_cdsa_plugin,
-libsecurity_cdsa_utilities, libsecurity_cdsa_utils, libsecurity_cssm, libsecurity_filedb,
-libsecurity_keychain, libsecurity_mds, libsecurity_pkcs12, libsecurity_sd_cspdl,
-libsecurity_utilities, libsecurityd, osx_private_sdk, Security-framework, stdenv }:
+{ CoreServices, Foundation, PCSC, Security, GSS, Kerberos, makeWrapper
+, fetchurl, libsecurity_apple_csp
+, libsecurity_apple_cspdl, libsecurity_apple_file_dl, libsecurity_apple_x509_cl
+, libsecurity_apple_x509_tp, libsecurity_asn1, libsecurity_cdsa_client
+, libsecurity_cdsa_plugin, libsecurity_cdsa_utilities
+, libsecurity_cdsa_utils, libsecurity_cssm, libsecurity_filedb
+, libsecurity_keychain, libsecurity_mds, libsecurity_pkcs12
+, libsecurity_sd_cspdl, libsecurity_utilities, libsecurityd
+, osx_private_sdk, Security-framework, stdenv, libsecurity_comcryption
+, libsecurity_codesigning, libsecurity_cryptkit, libsecurity_smime
+, xcbuild, CarbonHeaders-full}:
 
 stdenv.mkDerivation rec {
   version = "55115";
@@ -21,10 +25,12 @@ stdenv.mkDerivation rec {
 
     substituteInPlace cmsutil.c --replace \
       '<CoreServices/../Frameworks/CarbonCore.framework/Headers/MacErrors.h>' \
-      '"${apple_sdk.sdk}/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/CarbonCore.framework/Versions/A/Headers/MacErrors.h"'
+      '"${CarbonHeaders-full}/include/MacErrors.h"'
     substituteInPlace createFVMaster.c --replace \
       '<CoreServices/../Frameworks/CarbonCore.framework/Headers/MacErrors.h>' \
-      '"${apple_sdk.sdk}/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/CarbonCore.framework/Versions/A/Headers/MacErrors.h"'
+      '"${CarbonHeaders-full}/include/MacErrors.h"'
+    substituteInPlace authz.c \
+      --replace '<Security/AuthorizationPriv.h>' '"Security/AuthorizationPriv.h"'
   '';
 
   postUnpack = ''
@@ -39,26 +45,14 @@ stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = "-no_dtrace_dof";
 
-  makeFlags = [
-    "-f ${./GNUmakefile}"
-    "MAKEFILE_NAME=${./GNUmakefile}"
-    "GNUSTEP_MAKEFILES=${gnustep.make}/share/GNUstep/Makefiles"
-  ];
-
-  installFlags = [
-    "security_INSTALL_DIR=\$(out)/bin"
-  ];
-
   propagatedBuildInputs = [ GSS Kerberos Security-framework PCSC Foundation ];
 
   __propagatedImpureHostDeps = [ "/System/Library/Keychains" ];
 
   buildInputs = [
-    gnustep.make
     libsecurity_asn1
     libsecurity_utilities
     libsecurity_cdsa_utilities
-    libobjc
     libsecurity_cdsa_client
     libsecurity_keychain
     libsecurity_cssm
@@ -74,19 +68,13 @@ stdenv.mkDerivation rec {
     libsecurity_sd_cspdl
     libsecurity_filedb
     libsecurityd
-    makeWrapper
+    libsecurity_comcryption
+    libsecurity_cryptkit
+    xcbuild
+    libsecurity_codesigning
+    libsecurity_smime
   ];
 
-  NIX_CFLAGS_COMPILE = [
-    "-F${Security}/Library/Frameworks"
-    "-F${PCSC}/Library/Frameworks"
-    "-Wno-deprecated-declarations"
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/security --set DYLD_INSERT_LIBRARIES /usr/lib/libsqlite3.dylib
-  '';
-
   meta = with stdenv.lib; {
     description = "Command line interface to macOS keychains and Security framework";
     maintainers = with maintainers; [
@@ -97,4 +85,3 @@ stdenv.mkDerivation rec {
     license = licenses.apsl20;
   };
 }
-
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 2ac6328369cd..d39dd5bc4eb7 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -44,7 +44,7 @@ in
   };
 
   libobjc = apple-source-releases.objc4;
-  
+
   lsusb = callPackage ../os-specific/darwin/lsusb { };
 
   opencflite = callPackage ../os-specific/darwin/opencflite { };
@@ -69,6 +69,8 @@ in
 
   darling = callPackage ../os-specific/darwin/darling/default.nix { };
 
+  corecrypto = callPackage ../os-specific/darwin/darling/corecrypto.nix { };
+
   codesign = drv: if builtins.hasAttr "keychain" config then
     (runCommand "codesign" {
       nativeBuildInputs = [
@@ -80,12 +82,29 @@ in
     IDENTITY=${config.keychain.identity}
     PASS=${config.keychain.password}
     export HOME=$PWD
-    mkdir -p $PWD/Library/Keychains
-    cp ${config.keychain.file} $PWD/Library/Keychains
-    KEYCHAIN=$(basename $PWD/Library/Keychains/*)
+    mkdir -p $PWD/Library/Keychains $PWD/Library/Preferences
+    KEYCHAIN=nixpkgs.keychain
+    cp ${config.keychain.file} $PWD/Library/Keychains/$KEYCHAIN
+    cat > $PWD/Library/Preferences/com.apple.security.plist <<EOF
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+<plist version="1.0">
+<dict>
+	<key>DLDBSearchList</key>
+	<array>
+		<dict>
+			<key>DbName</key>
+			<string>~/Library/Keychains/nixpkgs.keychain</string>
+			<key>SubserviceType</key>
+			<integer>6</integer>
+		</dict>
+	</array>
+</dict>
+</plist>
+EOF
     security unlock-keychain -p $PASS $KEYCHAIN
     security set-keychain-settings -u $PWD/Library/Keychains/$KEYCHAIN
-    security find-identity -s codesigning $KEYCHAIN
+    # security find-identity -s codesigning $KEYCHAIN
 
     mkdir -p $out/bin
     for bin in ${drv}/bin/*; do
