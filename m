From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Mon, 20 Jul 2020 18:04:55 +0000
Message-ID: <66277.c661247000@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-661247000
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, sum of file sizes is just an approximation for real NAR size (which is what's measured here IIRC):
```
$ nix dump-path /nix/store/3gjadbpgnvfm7bri919zxvhrsrqar729-ghc-8.8.3 | wc -c
2455870208
# The community machine forces me to use a more elaborate command:
# nix --experimental-features nix-command dump-path /nix/store/3gjadbpgnvfm7bri919zxvhrsrqar729-ghc-8.8.3 | wc -c
```
