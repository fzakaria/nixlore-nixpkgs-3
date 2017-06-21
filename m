From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of depending on OSXPrivateSDK headers in runtime closures
Date: Wed, 21 Jun 2017 17:39:47 +0000
Message-ID: <26710.c310152633@nixpkgs.nixlore.dev>
In-Reply-To: <26710@nixpkgs.nixlore.dev>
References: <26710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26710#issuecomment-310152633
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I can help with that plan if you can expand upon in. My approach was to disallow runtime references to it.

From where do we get the headers if it's removed?

Level of effort:

```
$ git grep osx_private_sdk
pkgs/os-specific/darwin/apple-source-releases/libsecurity_apple_csp/default.nix:{ appleDerivation, apple_sdk, libsecurity_asn1, libsecurity_cdsa_plugin, libsecurity_cdsa_utilities, libsecurity_cdsa_utils, libsecurity_utilities, osx_private_sdk, stdenv }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_apple_csp/default.nix:        '${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/usr/include/CommonCrypto/CommonCryptorSPI.h'
pkgs/os-specific/darwin/apple-source-releases/libsecurity_apple_x509_cl/default.nix:{ appleDerivation, libsecurity_asn1, libsecurity_cdsa_client, libsecurity_cdsa_plugin, libsecurity_cdsa_utilities, libsecurity_filedb, libsecurity_keychain, libsecurity_utilities, libsecurityd, osx_private_sdk }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_asn1/default.nix:{ appleDerivation, libsecurity_cdsa_utilities, libsecurity_utilities, osx_private_sdk }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_cdsa_plugin/default.nix:{ appleDerivation, libsecurity_cdsa_utilities, libsecurity_cssm, libsecurity_utilities, osx_private_sdk, perl }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_cdsa_utilities/default.nix:{ CommonCrypto, appleDerivation, libsecurity_codesigning, libsecurity_utilities, m4, osx_private_sdk }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_cdsa_utils/default.nix:{ Security, appleDerivation, apple_sdk, cppcheck, libsecurity_cdsa_utilities, libsecurity_utilities, m4, osx_private_sdk }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_filedb/default.nix:{ appleDerivation, apple_sdk, libsecurity_cdsa_plugin, libsecurity_cdsa_utilities, libsecurity_utilities, osx_private_sdk }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_filedb/default.nix:    cp ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/usr/local/include/sandbox_private.h .
pkgs/os-specific/darwin/apple-source-releases/libsecurity_generic/default.nix:        ln -s ${pkgs.darwin.osx_private_sdk}/PrivateSDK10.9.sparse.sdk/System/Library/Frameworks/Security.framework/Versions/A/PrivateHeaders Security
pkgs/os-specific/darwin/apple-source-releases/libsecurity_keychain/default.nix:{ CF, Security, appleDerivation, apple_sdk, libsecurity_asn1, libsecurity_cdsa_client, libsecurity_cdsa_utilities, libsecurity_cdsa_utils, libsecurity_ocspd, libsecurity_pkcs12, libsecurity_utilities, libsecurityd, openssl, osx_private_sdk, security_dotmac_tp }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_keychain/default.nix:    cp ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/usr/include/xpc/private.h xpc
pkgs/os-specific/darwin/apple-source-releases/libsecurity_keychain/default.nix:    cp ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/usr/local/include/sandbox_private.h lib/sandbox.h
pkgs/os-specific/darwin/apple-source-releases/libsecurity_ocspd/default.nix:{ appleDerivation, bootstrap_cmds, libsecurity_cdsa_utilities, libsecurity_utilities, osx_private_sdk }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_pkcs12/default.nix:{ appleDerivation, libsecurity_asn1, libsecurity_cdsa_client, libsecurity_cdsa_utils, libsecurity_keychain, osx_private_sdk }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_utilities/default.nix:{ IOKit, appleDerivation, apple_sdk, libauto, libobjc, libsecurity_codesigning, osx_private_sdk, sqlite, stdenv }:
pkgs/os-specific/darwin/apple-source-releases/libsecurity_utilities/default.nix:      '"${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/System/Library/Frameworks/IOKit.framework/Versions/A/PrivateHeaders/pwr_mgt/IOPMLibPrivate.h"'
pkgs/os-specific/darwin/apple-source-releases/libsecurity_utilities/default.nix:    cp ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/usr/include/security_utilities/utilities_dtrace.h lib
pkgs/os-specific/darwin/apple-source-releases/libsecurity_utilities/default.nix:    cp -R ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/usr/local/include/bsm lib
pkgs/os-specific/darwin/apple-source-releases/libsecurityd/default.nix:{ appleDerivation, bootstrap_cmds, libsecurity_cdsa_client, libsecurity_cdsa_utilities, libsecurity_utilities, osx_private_sdk }:
pkgs/os-specific/darwin/apple-source-releases/libunwind/default.nix:{ stdenv, appleDerivation, dyld, osx_private_sdk }:
pkgs/os-specific/darwin/cf-private/default.nix:{ stdenv, osx_private_sdk, CF }:
pkgs/os-specific/darwin/cf-private/default.nix:    install -m 0644 ${osx_private_sdk}/PrivateSDK10.10.sparse.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/{${stdenv.lib.concatStringsSep "," headers}} $dest
pkgs/os-specific/darwin/security-tool/default.nix:libsecurity_utilities, libsecurityd, osx_private_sdk, Security-framework, stdenv }:
pkgs/os-specific/darwin/security-tool/default.nix:    ln -s ${osx_private_sdk}/PrivateSDK10.9.sparse.sdk/System/Library/Frameworks/Security.framework/Versions/A/PrivateHeaders Security
pkgs/top-level/all-packages.nix:      inherit osx_private_sdk;
pkgs/top-level/all-packages.nix:    osx_private_sdk = callPackage ../os-specific/darwin/osx-private-sdk {};
```
