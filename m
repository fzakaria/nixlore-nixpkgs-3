From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Sun, 17 Dec 2017 14:56:02 +0000
Message-ID: <32516.c352261246@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352261246
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I accidentally gave an incorrect error tail for `nix-build -A package` after `node2nix`. The real error tail is:
```
> react-polymorph@0.3.1 postinstall /nix/store/d3i3agpd09x5abvpic2l8b68d7wi8mc1-node-dependencies-daedalus-0.8.0/daedalus/node_modules/react-polymorph
> postinstall-build lib --only-as-dependency

sh: postinstall-build: command not found
```

I wasn't able to try `nixfromnpm` because it didn't compile on my NixOS. It raised an error:
```
In-place registering parsers-0.12.7...
Preprocessing test suite 'doctests' for parsers-0.12.7...

tests/doctests.hs:16:8:
    Could not find module ‘Build_doctests’
    Use -v to see a list of the files searched for.
builder for ‘/nix/store/ba1j04lj41qwn19ghdkvgnqhccc9ds65-parsers-0.12.7.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/3g8lc26nh7ryyjw5wcd3w5ap4sms6xc3-ghc-7.10.2-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/3g8lc26nh7ryyjw5wcd3w5ap4sms6xc3-ghc-7.10.2-with-packages.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
Maybe some package that nixfromnpm depends on is broken on NixOS at the moment?
