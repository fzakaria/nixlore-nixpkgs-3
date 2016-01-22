From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: My build expression for pandoc 1.16.0.2 doesn't work on release-15.09
Date: Fri, 22 Jan 2016 13:59:24 +0000
Message-ID: <12547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12547
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am trying to install pandoc 1.16.0.2 from nixpkgs on ubuntu 12.04 and faced build failures. Below are the channels I have setup

stable https://nixos.org/channels/nixos-15.09
nixpkgs https://nixos.org/channels/nixpkgs-unstable

After overriding the  version numbers used for pandoc-types and cmark, I was able to get the compilation done but the tests fail with the below error.
```
$ nix-shell '<nixpkgs>' -A haskellPackages.pandoc
[nix-shell:/tmp]$ genericBuild
...
/tmp/pandoc/dist/build/pandoc/pandoc: error while loading shared libraries: libHSpandoc-1.16.0.2-EINNBloJvOm7LsGav5qaxx-ghc7.10.3.so: cannot open shared object file: No such file or directory
```
My configuration files are below. Could you please provide pointers on solving this issue?
Thanks and Regards,
Venkat

`.nixpkgs/config.nix`
```
{
  packageOverrides = super: let self = super.pkgs; in
  {
     haskellPackages = super.recurseIntoAttrs(super.haskellPackages.override{
        overrides = self: super:
        let callPackage = self.callPackage; in {
            diagrams-pandoc = callPackage ./local/diagrams-pandoc.nix {};
            hakyll-diagrams = callPackage ./local/hakyll-diagrams.nix {};
            pandoc-csv2table = callPackage ./local/pandoc-csv2table.nix {};
        pandoc-types = self.pandoc-types_1_16;
        cmark = self.cmark_0_5_0;
        pandoc = (callPackage ./local/pandoc.nix {}).overrideDerivation (
        oldAttrs: {
        postUnPack = ''git submodule update --init'';
        }
        );
        };
       });
  };

 allowUnfree = true;
}
```
`.nixpkgs/local/pandoc.nix`
```
{ mkDerivation, aeson, ansi-terminal, array, base
, base64-bytestring, binary, blaze-html, blaze-markup, bytestring
, cmark, containers, data-default, deepseq, Diff, directory
, executable-path, extensible-exceptions, filemanip, filepath
, ghc-prim, haddock-library, highlighting-kate, hslua, HTTP
, http-client, http-client-tls, http-types, HUnit, JuicyPixels, mtl
, network, network-uri, old-time, pandoc-types, parsec, process
, QuickCheck, random, scientific, SHA, stdenv, syb, tagsoup
, temporary, test-framework, test-framework-hunit
, test-framework-quickcheck2, texmath, text, time
, unordered-containers, vector, xml, yaml, zip-archive, zlib
}:
mkDerivation {
  pname = "pandoc";
  version = "1.16.0.2";
  src = /home/vmandela/p-code/pandoc;
  isLibrary = true;
  isExecutable = true;
  libraryHaskellDepends = [
    aeson array base base64-bytestring binary blaze-html blaze-markup
    bytestring cmark containers data-default deepseq directory
    extensible-exceptions filemanip filepath ghc-prim haddock-library
    highlighting-kate hslua HTTP http-client http-client-tls http-types
    JuicyPixels mtl network network-uri old-time pandoc-types parsec
    process random scientific SHA syb tagsoup temporary texmath text
    time unordered-containers vector xml yaml zip-archive zlib
  ];
  executableHaskellDepends = [
    aeson base bytestring containers directory extensible-exceptions
    filepath highlighting-kate HTTP network network-uri pandoc-types
    text yaml
  ];
  testHaskellDepends = [
    ansi-terminal base bytestring containers Diff directory
    executable-path filepath highlighting-kate HUnit pandoc-types
    process QuickCheck syb test-framework test-framework-hunit
    test-framework-quickcheck2 text zip-archive
  ];
  homepage = "http://pandoc.org";
  description = "Conversion between markup formats";
  license = "GPL";
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12547
