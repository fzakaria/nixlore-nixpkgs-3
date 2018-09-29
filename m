From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell package & docker is too big: 2.3G
Date: Sat, 29 Sep 2018 10:04:34 +0000
Message-ID: <47504.c425633209@nixpkgs.nixlore.dev>
In-Reply-To: <47504@nixpkgs.nixlore.dev>
References: <47504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47504#issuecomment-425633209
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks so much!!! i love you.
i resolve it now.
```
{ mkDerivation, aeson, base, bytestring, stdenv, dockerTools }:
let 
  helloworld= mkDerivation {
    pname = "HelloWorld";
    version = "0.1.0.0";
    src = ./.;
    # isLibrary = true;
    isExecutable = true;
    libraryHaskellDepends = [ aeson base bytestring ];
    executableHaskellDepends = [ base ];
    testHaskellDepends = [ base ];
    homepage = "https://github.com/githubuser/HelloWorld#readme";
    license = stdenv.lib.licenses.bsd3;

    enableSharedExecutables = false;
    enableLibraryProfiling = false;
    isLibrary = false;
    doHaddock = false;
    postFixup = "rm -rf $out/lib $out/nix-support $out/share/doc";

  } ;
in
dockerTools.buildImage {
  name = "helloworld" ;
  tag = "latest" ;
  contents = [ helloworld ] ;
  config = {
    Cmd = [ "/bin/helloworld" ] ;
  } ;
}

```
