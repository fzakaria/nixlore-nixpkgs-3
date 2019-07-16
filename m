From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Build Tensorflow and libtensorflow from source
Date: Tue, 16 Jul 2019 19:58:24 +0000
Message-ID: <64716.c511962902@nixpkgs.nixlore.dev>
In-Reply-To: <64716@nixpkgs.nixlore.dev>
References: <64716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64716#issuecomment-511962902
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you mean that you're trying to verify that it's perfectly reproducible **with** the pyc patch?

For what it's worth for verification I used my [nix-rebuild](https://github.com/timokau/dotfiles/blob/08be2f95a09f0e2a679daedbeb79001d6fbcefe8/scripts/bin/nix-rebuild) script like this:

```
try=0
while nix-rebuild python2.pkgs.tensorflow >logs/$try.log 2>&1; do
    echo "$try done"
    (( try += 1 ))
done
````

And just let that run overnight.
