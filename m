From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KDE Plasma 5.7 and KDE Frameworks 5.24
Date: Mon, 11 Jul 2016 19:43:55 +0000
Message-ID: <16838.c231842706@nixpkgs.nixlore.dev>
In-Reply-To: <16838@nixpkgs.nixlore.dev>
References: <16838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16838#issuecomment-231842706
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked out 411e59c, rebased onto 65ac26e28a9191cb95410832e2272a1fe1d910e9 and ran
```
nix-build -E 'with import <nixpkgs>{}; with pkgs; with stdenv.lib; builtins.filter isDerivation (builtins.attrValues kde5)' -I nixpkgs=.
```
Calamares seems to fail:
```
[ 23%] Generating nl-plasmanetworkmanagement_sshui.gmo
[ 23%] Generating nl-plasmanetworkmanagement_pptpui.gmo
/tmp/nix-build-calamares-1.0.drv-0/calamares-dabfb68/src/libcalamaresui/utils/YamlUtils.cpp: In function 'QVariant CalamaresUtils::yamlToVariant(const YAML::Node&)':
/tmp/nix-build-calamares-1.0.drv-0/calamares-dabfb68/src/libcalamaresui/utils/YamlUtils.cpp:46:42: error: 'yamlScalarToVariant' was not declared in this scope
         return yamlScalarToVariant( node );
                                          ^
/tmp/nix-build-calamares-1.0.drv-0/calamares-dabfb68/src/libcalamaresui/utils/YamlUtils.cpp:49:44: error: 'yamlSequenceToVariant' was not declared in this scope
         return yamlSequenceToVariant( node );
                                            ^
/tmp/nix-build-calamares-1.0.drv-0/calamares-dabfb68/src/libcalamaresui/utils/YamlUtils.cpp:52:39: error: 'yamlMapToVariant' was not declared in this scope
         return yamlMapToVariant( node );
                                       ^
[ 23%] Generating nl-plasmanetworkmanagement_openvpnui.gmo
[ 23%] Generating nl-plasmanetworkmanagement_openswanui.gmo
[ 23%] Generating nl-plasmanetworkmanagement_openconnectui.gmo
[ 24%] Generating nl-plasmanetworkmanagement_l2tpui.gmo
[ 24%] Generating nl-plasmanetworkmanagement-libs.gmo
src/libcalamaresui/CMakeFiles/calamaresui.dir/build.make:217: recipe for target 'src/libcalamaresui/CMakeFiles/calamaresui.dir/utils/YamlUtils.cpp.o' failed
make[2]: *** [src/libcalamaresui/CMakeFiles/calamaresui.dir/utils/YamlUtils.cpp.o] Error 1
CMakeFiles/Makefile2:208: recipe for target 'src/libcalamaresui/CMakeFiles/calamaresui.dir/all' failed
make[1]: *** [src/libcalamaresui/CMakeFiles/calamaresui.dir/all] Error 2
Makefile:127: recipe for target 'all' failed
make: *** [all] Error 2
note: keeping build directory ‘/tmp/nix-build-calamares-1.0.drv-0’
builder for ‘/nix/store/z7rybvgi2kgf7p0ifybaz2p7gbvdd9h0-calamares-1.0.drv’ failed with exit code 2
```
