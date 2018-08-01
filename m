From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS has a runtime dependency on GHC
Date: Wed, 01 Aug 2018 21:56:52 +0000
Message-ID: <44157.c409737678@nixpkgs.nixlore.dev>
In-Reply-To: <44157@nixpkgs.nixlore.dev>
References: <44157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44157#issuecomment-409737678
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is intentional. Something about resolving plugins:

```
$ nix why-depends /nix/store/6j7l4wd03qlrjxidn414qhwr37m0zj7g-ghcjs-8.4.0.1 /nix/store/yc8an71h8cah8w6fw0xykjxl68a8j1h7-ghc-8.4.3
/nix/store/6j7l4wd03qlrjxidn414qhwr37m0zj7g-ghcjs-8.4.0.1
╚═══lib/ghcjs-8.4.0.1/ghc_libdir: …/nix/store/yc8an71h8cah8w6fw0xykjxl68a8j1h7-ghc-8.4.3/lib/ghc-8.4.3…
    => /nix/store/yc8an71h8cah8w6fw0xykjxl68a8j1h7-ghc-8.4.3
```
