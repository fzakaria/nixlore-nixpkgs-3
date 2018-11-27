From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell mkDerivation env attribute sucks in the source
Date: Tue, 27 Nov 2018 20:18:43 +0000
Message-ID: <51079.c442202474@nixpkgs.nixlore.dev>
In-Reply-To: <51079@nixpkgs.nixlore.dev>
References: <51079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51079#issuecomment-442202474
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`env` does not reference `src`. Here is proof:

~~~~
/tmp $ cabal get lub
Downloading  lub-0.1.7
Downloaded   lub-0.1.7
Unpacking to lub-0.1.7/

/tmp $ cd lub-0.1.7

/tmp/lub-0.1.7 $ cabal2nix --shell cabal://lub >shell.nix

/tmp/lub-0.1.7 $ dd if=/dev/zero of=big bs=$((1024*1024)) count=500
500+0 records in
500+0 records out
524288000 bytes (524 MB, 500 MiB) copied, 0.119223 s, 4.4 GB/s

/tmp/lub-0.1.7 $ nix-shell --run zsh
these derivations will be built:
  /nix/store/r5flaqch6g99ms9cn5lmcy6qp2iganla-ghc-8.4.4-with-packages.drv
these paths will be fetched (1.59 MiB download, 8.90 MiB unpacked):
  /nix/store/60dp36l89ga5wrdfp1pp8srcsgdnjn4v-bash-interactive-4.4-p23-man
  /nix/store/c3rmm8haigs4j9yv1kmxkwys9yylmnmq-unamb-0.2.7
  /nix/store/czdrkg5m2avxjclyrfmyj7jdg04jqmgn-unamb-0.2.7-doc
  /nix/store/gahjzf8ii69s6fnyp1pjbxsdsd8zcqpj-bash-interactive-4.4-p23-dev
  /nix/store/rbw2vhaqs79a3f3vvmky7cvyjdhaa8mv-bash-interactive-4.4-p23-info
  /nix/store/rr09yd980jjbx9q4cfnwwzhax3q8za8s-bash-interactive-4.4-p23-doc
  /nix/store/sik5ydsar56zw8mm4ygdclpcz9hq16ia-readline-7.0p5
  /nix/store/sncyhsg7zc06hc31lncj4hsy3dh5wmi1-bash-interactive-4.4-p23
copying path '/nix/store/rbw2vhaqs79a3f3vvmky7cvyjdhaa8mv-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/rr09yd980jjbx9q4cfnwwzhax3q8za8s-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/60dp36l89ga5wrdfp1pp8srcsgdnjn4v-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/sik5ydsar56zw8mm4ygdclpcz9hq16ia-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/czdrkg5m2avxjclyrfmyj7jdg04jqmgn-unamb-0.2.7-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/sncyhsg7zc06hc31lncj4hsy3dh5wmi1-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/gahjzf8ii69s6fnyp1pjbxsdsd8zcqpj-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/c3rmm8haigs4j9yv1kmxkwys9yylmnmq-unamb-0.2.7' from 'https://cache.nixos.org'...
building '/nix/store/r5flaqch6g99ms9cn5lmcy6qp2iganla-ghc-8.4.4-with-packages.drv'...

/tmp/lub-0.1.7 $
~~~~

`big` isn't copied.
