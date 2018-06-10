From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Servant fails to build with doHaddock = false
Date: Sun, 10 Jun 2018 07:58:35 +0000
Message-ID: <41783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41783
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
Building library for servant-0.11..
[ 1 of 23] Compiling Servant.API.Alternative ( src/Servant/API/Alternative.hs, dist/build/Servant/API/Alternative.o )
[ 2 of 23] Compiling Servant.API.BasicAuth ( src/Servant/API/BasicAuth.hs, dist/build/Servant/API/BasicAuth.o )
[ 3 of 23] Compiling Servant.API.Capture ( src/Servant/API/Capture.hs, dist/build/Servant/API/Capture.o )
[ 4 of 23] Compiling Servant.API.ContentTypes ( src/Servant/API/ContentTypes.hs, dist/build/Servant/API/ContentTypes.o )
[ 5 of 23] Compiling Servant.API.Empty ( src/Servant/API/Empty.hs, dist/build/Servant/API/Empty.o )
[ 6 of 23] Compiling Servant.API.Experimental.Auth ( src/Servant/API/Experimental/Auth.hs, dist/build/Servant/API/Experimental/Auth.o )
[ 7 of 23] Compiling Servant.API.Header ( src/Servant/API/Header.hs, dist/build/Servant/API/Header.o )
[ 8 of 23] Compiling Servant.API.HttpVersion ( src/Servant/API/HttpVersion.hs, dist/build/Servant/API/HttpVersion.o )
[ 9 of 23] Compiling Servant.API.IsSecure ( src/Servant/API/IsSecure.hs, dist/build/Servant/API/IsSecure.o )
[10 of 23] Compiling Servant.API.QueryParam ( src/Servant/API/QueryParam.hs, dist/build/Servant/API/QueryParam.o )
[11 of 23] Compiling Servant.API.Raw  ( src/Servant/API/Raw.hs, dist/build/Servant/API/Raw.o )
[12 of 23] Compiling Servant.API.RemoteHost ( src/Servant/API/RemoteHost.hs, dist/build/Servant/API/RemoteHost.o )
[13 of 23] Compiling Servant.API.ReqBody ( src/Servant/API/ReqBody.hs, dist/build/Servant/API/ReqBody.o )
[14 of 23] Compiling Servant.API.ResponseHeaders ( src/Servant/API/ResponseHeaders.hs, dist/build/Servant/API/ResponseHeaders.o )
[15 of 23] Compiling Servant.API.Sub  ( src/Servant/API/Sub.hs, dist/build/Servant/API/Sub.o )
[16 of 23] Compiling Servant.API.Vault ( src/Servant/API/Vault.hs, dist/build/Servant/API/Vault.o )
[17 of 23] Compiling Servant.API.Verbs ( src/Servant/API/Verbs.hs, dist/build/Servant/API/Verbs.o )
[18 of 23] Compiling Servant.API.TypeLevel ( src/Servant/API/TypeLevel.hs, dist/build/Servant/API/TypeLevel.o )
[19 of 23] Compiling Servant.API.WithNamedContext ( src/Servant/API/WithNamedContext.hs, dist/build/Servant/API/WithNamedContext.o )
[20 of 23] Compiling Servant.Utils.Links ( src/Servant/Utils/Links.hs, dist/build/Servant/Utils/Links.o )
[21 of 23] Compiling Servant.API      ( src/Servant/API.hs, dist/build/Servant/API.o )
[22 of 23] Compiling Servant.Utils.Enter ( src/Servant/Utils/Enter.hs, dist/build/Servant/Utils/Enter.o )
[23 of 23] Compiling Servant.API.Internal.Test.ComprehensiveAPI ( src/Servant/API/Internal/Test/ComprehensiveAPI.hs, dist/build/Servant/API/Internal/Test/ComprehensiveAPI.o )
ignoring (possibly broken) abi-depends field for packages
haddockPhase
installing
Installing library in /nix/store/qnwxvgzsvb2a4imjcw7smwc6n4b6rvsr-servant-0.11/lib/ghc-8.2.2/servant-0.11
ln: failed to create symbolic link '/share/doc/servant': No such file or directory
```

Because `$doc` is undefined here: https://github.com/NixOS/nixpkgs/blob/release-18.03/pkgs/development/haskell-modules/configuration-common.nix#L691

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41783
