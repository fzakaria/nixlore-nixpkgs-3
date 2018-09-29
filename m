From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell package & docker is too big: 2.3G
Date: Sat, 29 Sep 2018 00:53:49 +0000
Message-ID: <47504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47504
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i built the docker image for haskell project, but it result in huge size image.
the code is very simple for testing fnproject.
what's the things i can do?
```
[larluo@larluo-nixos:~/my-repo/HelloWorld]$ ls -l /nix/store/cf2nv6pcgacf913k01hn2ai0km047yf9-docker-image-helloworld.tar.gz
-r--r--r-- 1 root root 414402573 Jan  1  1970 /nix/store/cf2nv6pcgacf913k01hn2ai0km047yf9-docker-image-helloworld.tar.gz

[larluo@larluo-nixos:~/my-repo/HelloWorld]$ docker images
REPOSITORY           TAG                 IMAGE ID            CREATED             SIZE
helloworld           latest              8957d409049b        48 years ago        2.3GB

[larluo@larluo-nixos:~/my-repo/HelloWorld]$ du -sh /nix/store/mya858x78vzw72vz4xw750hvaw39fg2d-HelloWorld-0.1.0.0
1.9M    /nix/store/mya858x78vzw72vz4xw750hvaw39fg2d-HelloWorld-0.1.0.0

[larluo@larluo-nixos:~/my-repo/HelloWorld]$ cat default.nix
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

[larluo@larluo-nixos:~/my-repo/HelloWorld]$ cat src/Lib.hs
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE OverloadedStrings #-}

module Lib
    ( someFunc
    ) where

import Data.Aeson (decodeStrict, FromJSON)
import GHC.Generics
import Data.Maybe (fromMaybe)

import qualified Data.ByteString as B

data Greeting = Greeting { name :: String }
  deriving (Generic, Show)
instance FromJSON Greeting

handle :: B.ByteString  -> String
handle input = fromMaybe "World" (name <$> decodeStrict input)

someFunc :: IO ()
someFunc = do
  input <- B.getContents
  putStrLn $ "Hello, " ++ (handle input)

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47504
