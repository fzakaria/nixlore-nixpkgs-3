From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.starfish: init at 0.1.3
Date: Sat, 13 Jul 2019 19:27:53 +0000
Message-ID: <64692.c511147767@nixpkgs.nixlore.dev>
In-Reply-To: <64692@nixpkgs.nixlore.dev>
References: <64692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64692#issuecomment-511147767
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get `python27Packages.trackpy`'s tests passing on darwin:

```
  checkPhase = stdenv.lib.optionalString stdenv.isDarwin ''
    export HOME=$(mktemp -d)
    mkdir -p $HOME/.matplotlib
    echo "backend: ps" > $HOME/.matplotlib/matplotlibrc
  '' + ''
    pytest tra...
```

Note I often tend to take `stdenv` as an argument because it not only removes the need for `.lib`, but also gives you useful things I often need like platform tests.

(TBH it might be worth taking the condition out of that and just doing it for all platforms as it will remove the risk of any platform attempting to e.g. open an X server)
