From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of depending on OSXPrivateSDK headers in runtime closures
Date: Sat, 08 Jul 2017 22:06:37 +0000
Message-ID: <26710.c313883765@nixpkgs.nixlore.dev>
In-Reply-To: <26710@nixpkgs.nixlore.dev>
References: <26710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26710#issuecomment-313883765
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the PR is merged the level of effort should be small; 

```
$ git grep osx_private_sdk                                                                                                                                                                    
pkgs/os-specific/darwin/apple-source-releases/libsecurity_filedb/default.nix:{ appleDerivation, apple_sdk, libsecurity_cdsa_plugin, libsecurity_cdsa_utilities, libsecurity_utilities, osx_private_sdk }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_filedb/default.nix:    cp ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/usr/local/include/sandbox_private.h .
pkgs/os-specific/darwin/apple-source-releases/libsecurity_generic/default.nix:        ln -s ${pkgs.darwin.osx_private_sdk}/PrivateSDK10.9.sparse.sdk/System/Library/Frameworks/Security.framework/Versions/A/PrivateHeaders Security
pkgs/os-specific/darwin/apple-source-releases/libsecurity_keychain/default.nix:{ CF, Security, appleDerivation, apple_sdk, libsecurity_asn1, libsecurity_cdsa_client, libsecurity_cdsa_utilities, libsecurity_cdsa_utils, libsecurity_ocspd, libsecurity_pkcs12, libsecurity_utilities, libsecurityd, openssl, osx_private_sdk, security_dotmac_tp }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_keychain/default.nix:    cp ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/usr/include/xpc/private.h xpc
pkgs/os-specific/darwin/apple-source-releases/libsecurity_keychain/default.nix:    cp ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/usr/local/include/sandbox_private.h lib/sandbox.h
pkgs/os-specific/darwin/apple-source-releases/libsecurity_utilities/default.nix:{ IOKit, appleDerivation, apple_sdk, libauto, libobjc, libsecurity_codesigning, sqlite, stdenv, osx_private_sdk }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_utilities/default.nix:    cp ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/usr/include/security_utilities/utilities_dtrace.h lib
pkgs/os-specific/darwin/apple-source-releases/libsecurity_utilities/default.nix:    cp -R ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/usr/local/include/bsm lib
pkgs/os-specific/darwin/cf-private/default.nix:{ stdenv, osx_private_sdk, CF }:
pkgs/os-specific/darwin/cf-private/default.nix:    install -m 0644 ${osx_private_sdk}/PrivateSDK10.10.sparse.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/{${stdenv.lib.concatStringsSep "," headers}} $dest
pkgs/os-specific/darwin/security-tool/default.nix:libsecurity_utilities, libsecurityd, osx_private_sdk, Security-framework, stdenv }:
pkgs/os-specific/darwin/security-tool/default.nix:    ln -s ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/System/Library/Frameworks/Security.framework/Versions/A/PrivateHeaders Security
pkgs/top-level/all-packages.nix:      inherit osx_private_sdk;
pkgs/top-level/all-packages.nix:    osx_private_sdk = callPackage ../os-specific/darwin/osx-private-sdk {};
```
