From: "complyue" <complyue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Sun, 17 Nov 2019 15:27:36 +0000
Message-ID: <73443.c554756573@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-554756573
X-GitHub-Login: complyue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I can only access my mac desktop tomorrow where I had most investigations done, while I'm trying to reproduce the case with my linux laptop, it appears I might have used wrong cmdl to build things, now I come with a quick reproduction steps for my new findings:

Using the unstable channel of nixpkgs:
```bash
cyue@cyuembpx:~$ env | grep NIX
NIX_PROFILES=/nix/var/nix/profiles/default /home/cyue/.nix-profile
NIX_PATH=/home/cyue/.nix-defexpr/channels
NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
cyue@cyuembpx:~$ ls -lh ~/.nix-defexpr/channels/*
lrwxrwxrwx 1 cyue cyue 60 1月   1  1970 /home/cyue/.nix-defexpr/channels/manifest.nix -> /nix/store/8xyjvi9bx26l9qbvnrcjpzq8vsvq5c9x-env-manifest.nix
lrwxrwxrwx 1 cyue cyue 86 1月   1  1970 /home/cyue/.nix-defexpr/channels/nixpkgs -> /nix/store/dmdqvlxfk7c5gj4jg8iv77d8bmyk3c12-nixpkgs-20.03pre199995.895874d2145/nixpkgs
cyue@cyuembpx:~$ 
```
Taking latest `websockets-0.12.6.1` from hackage as the build target:
```bash
cyue@cyuembpx:~$ mkdir /nix/issue73443
cyue@cyuembpx:~$ cd /nix/issue73443/
cyue@cyuembpx:/nix/issue73443$ cabal get websockets
Unpacking to websockets-0.12.6.1/
cyue@cyuembpx:/nix/issue73443$ cd websockets-0.12.6.1/
```
This method fails:
```bash
cyue@cyuembpx:/nix/issue73443/websockets-0.12.6.1$ nix-shell '<nixpkgs>' -A 'haskellPackages.websockets'

[nix-shell:/nix/issue73443/websockets-0.12.6.1]$ cabal v2-build
Resolving dependencies...
Build profile: -w ghc-8.6.5 -O1
In order, the following will be built (use -v for more details):
 - websockets-0.12.6.1 (lib) (first run)
Configuring library for websockets-0.12.6.1..
Preprocessing library for websockets-0.12.6.1..
Building library for websockets-0.12.6.1..
[ 1 of 16] Compiling Network.WebSockets.Connection.Options ( 
 ...
[16 of 16] Compiling Network.WebSockets ( src/Network/WebSockets.hs, /nix/issue73443/websockets-0.12.6.1/dist-newstyle/build/x86_64-linux/ghc-8.6.5/websockets-0.12.6.1/build/Network/WebSockets.o )
/nix/store/cg0k49h66nkdqx6ccwnqr0i4q0fnfznc-binutils-2.31.1/bin/ld: cannot find -lz
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)

[nix-shell:/nix/issue73443/websockets-0.12.6.1]$ exit
cyue@cyuembpx:/nix/issue73443/websockets-0.12.6.1$ 
```
This method succeeds:
```bash
cyue@cyuembpx:/nix/issue73443/websockets-0.12.6.1$ nix-shell -E 'with import <nixpkgs> {}; haskellPackages.shellFor {packages=p: [p.websockets];}'

[nix-shell:/nix/issue73443/websockets-0.12.6.1]$ cabal v2-clean

[nix-shell:/nix/issue73443/websockets-0.12.6.1]$ cabal v2-build
Resolving dependencies...
Build profile: -w ghc-8.6.5 -O1
In order, the following will be built (use -v for more details):
 - websockets-0.12.6.1 (lib) (first run)
Configuring library for websockets-0.12.6.1..
Preprocessing library for websockets-0.12.6.1..
Building library for websockets-0.12.6.1..
[ 1 of 16] Compiling Network.WebSockets.Connection.Options ( src/Network/WebSockets/Connection/Options.hs, /nix/issue73443/websockets-0.12.6.1/dist-newstyle/build/x86_64-linux/ghc-8.6.5/websockets-0.12.6.1/build/Network/WebSockets/Connection/Options.o )
 ...
[16 of 16] Compiling Network.WebSockets ( src/Network/WebSockets.hs, /nix/issue73443/websockets-0.12.6.1/dist-newstyle/build/x86_64-linux/ghc-8.6.5/websockets-0.12.6.1/build/Network/WebSockets.o )

[nix-shell:/nix/issue73443/websockets-0.12.6.1]$ 
```
I used to assume `nix-shell -A` does the same as `nix-shell -E` with `haskellPackages.shellFor`, so clearly wrong since the above result shows.

it's very prolly I was failed by `nix-shell -A` while `shellFor` could have worked me out, in which case the original suspicion is plain wrong and this issue should be closed.
(btw I just saw your https://github.com/cdepillabout/post-about-nix-and-haskell/blob/master/2019-08-03-q-and-as-about-nix-for-haskellers.md and https://github.com/cdepillabout/nix-cabal-example-project, I regret I haven't discovered earlier, so delightful life-saving)

I'm still building local GHC to make progress in my linux env, will have you posted about any progress.
