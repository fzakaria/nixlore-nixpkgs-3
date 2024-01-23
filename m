From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Tue, 23 Jan 2024 22:59:37 +0000
Message-ID: <61575.c1907059901@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-1907059901
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying using  #279413 results into:

```
> [1 of 3] Compiling Data.Functor.Contravariant.Divisible ( src/Data/Functor/Contravariant/Divisible.hs, nothing )
       >
       > src/Data/Functor/Contravariant/Divisible.hs:80:1: error: [GHC-47808]
       >     Failed to load dynamic interface file for Data.StateVar:
       >       Exception when reading interface file  /nix/store/0zra1ap4xaz85zsk66f5v068iv2962w3-StateVar-static-x86_64-unknown-linux-musl-1.2.2/lib/ghc-9.8.1/lib/x86_64-linux-ghc-9.8.1/StateVar-1.2.2-5a1gBGjK3e549OW9PiZw1R/Data/StateVar.dyn_hi
       >         /nix/store/0zra1ap4xaz85zsk66f5v068iv2962w3-StateVar-static-x86_64-unknown-linux-musl-1.2.2/lib/ghc-9.8.1/lib/x86_64-linux-ghc-9.8.1/StateVar-1.2.2-5a1gBGjK3e549OW9PiZw1R/Data/StateVar.dyn_hi: withBinaryFile: does not exist (No such file or directory)
       >    |
       > 80 | import Data.StateVar
       >    | ^^^^^^^^^^^^^^^^^^^^
       > load' failed
       For full logs, run 'nix log /nix/store/lyxvivpnq4q5m53bg8fa3jrjws5clagk-contravariant-static-x86_64-unknown-linux-musl-1.5.5.drv'.
```
