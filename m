From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2jaqt: make it work again
Date: Sun, 01 Mar 2020 15:18:50 +0000
Message-ID: <81301.c593108721@nixpkgs.nixlore.dev>
In-Reply-To: <81301@nixpkgs.nixlore.dev>
References: <81301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81301#issuecomment-593108721
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran Thanks for the review!

These faust scripts are all compilers, so they need a file to compile:
```
touch tst.dsp
echo "process = +;" > tst.dsp
faust2jack tst.dsp
./tst
```
Note that I used ``faust2jack`` and not ``faust2jaqt``  since for some of these scripts there is, as you noted, a difference  between running them in nix shell or not, see https://github.com/NixOS/nixpkgs/issues/78610

To test  ``faust2jaqt``, you need to run it from inside a suitable nix-shell.
I use
```
nix-shell --command zsh $NIXPKGS -A magnetophonDSP.faustCompressors
```
but guess/hope you found a simpler and more generic command; I'm quite new to nix-shell.  
What did you use to get in a suitable shell?
