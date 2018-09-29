From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell package & docker is too big: 2.3G
Date: Sat, 29 Sep 2018 04:24:10 +0000
Message-ID: <47504.c425614711@nixpkgs.nixlore.dev>
In-Reply-To: <47504@nixpkgs.nixlore.dev>
References: <47504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47504#issuecomment-425614711
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably a consequence of how Haskell is linked in Nixpkgs. The compiler and libraries are included together. Docker images in general are pretty small. For instance try:
```
with import <nixpkgs> {};
dockerTools.buildImage {
  name = "hello" ;
  tag = "latest" ;
  contents = [ hello ] ;
  config = {
    Cmd = [ "/bin/hello" ] ;
  } ;
}
```
You may have better luck with doing this to make haskell build statically:
```
{ mkDerivation, aeson, base, bytestring, stdenv, dockerTools }:
let 
  helloworld= mkDerivation {
    pname = "HelloWorld";
    version = "0.1.0.0";
    src = ./.;
    isLibrary = true;
    isExecutable = true;
    libraryHaskellDepends = [ aeson base bytestring ];
    executableHaskellDepends = [ base ];
    testHaskellDepends = [ base ];
    homepage = "https://github.com/githubuser/HelloWorld#readme";
    license = stdenv.lib.licenses.bsd3;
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
Static linking will probably fix it, at least a little bit.
