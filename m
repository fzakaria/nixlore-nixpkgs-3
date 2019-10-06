From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mpld3: init at 0.3
Date: Sun, 06 Oct 2019 18:51:39 +0000
Message-ID: <70457.c538776422@nixpkgs.nixlore.dev>
In-Reply-To: <70457@nixpkgs.nixlore.dev>
References: <70457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70457#issuecomment-538776422
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually possible to get the tests running by encouraging `matplotlib` to use e.g. the `ps` backend something like:

```
  checkInputs = [ nose ];
  checkPhase = ''
    export HOME=$TMPDIR
    mkdir -p $HOME/.config/matplotlib
    echo "backend: ps" > $HOME/.config/matplotlib/matplotlibrc
    ln -s $HOME/.config/matplotlib $HOME/.matplotlib

    nosetests mpld3
  '';
```

However a number of these tests genuinely fail and I'm not totally sure about the compatibility of this release with our current `matplotlib` and `numpy`. Do you find this package works well enough for you?
