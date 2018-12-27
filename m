From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cachix is broken
Date: Thu, 27 Dec 2018 18:14:54 +0000
Message-ID: <52985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52985
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It might be worth noting that to get to this point, other `haskellPackages` need to patched, https://pastebin.com/raw/1fbxxNie.
Namely its dependency `servant-streaming-client`.
```
src/Servant/Streaming/Client/Internal.hs:50:19: error:
    Variable not in scope:
      runStreamingResponse
        :: a1 -> (GenResponse a0 -> a0) -> IO BS.ByteString
   |
50 |     respStream <- runStreamingResponse <$> streamingRequest req
   |                   ^^^^^^^^^^^^^^^^^^^^

src/Servant/Streaming/Client/Internal.hs:50:44: error:
    Variable not in scope: streamingRequest :: Request -> m a1
   |
50 |     respStream <- runStreamingResponse <$> streamingRequest req
   |                                            ^^^^^^^^^^^^^^^^
```
### Steps to reproduce
```sh
nix-build '<nixpkgs>' -A cachix
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.0, NixOS, 19.03.git.c8c39b4 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6526_9f99d624`
 - channels(root): `"nixos-19.03pre162671.44b02b52ea6"`
 - nixpkgs: `$HOME/Downloads/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52985
