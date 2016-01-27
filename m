From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: support sha512
Date: Wed, 27 Jan 2016 14:52:06 +0000
Message-ID: <12645.c175665599@nixpkgs.nixlore.dev>
In-Reply-To: <12645@nixpkgs.nixlore.dev>
References: <12645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12645#issuecomment-175665599
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I got a `unknown hash algorithm ‘sha512’` error when I try SHA512 version of firefox-bin package (https://github.com/taku0/nixpkgs/tree/firefox-bin-44.0-sha512) despite of I have installed Nix 1.11.1.

```
$ nixos-version
15.09.897.aa2d714 (Dingo)

$ nix-env -i -f ~/src/nixpkgs/ nix
(snip)

$ nix-env --version
nix-env (Nix) 1.11.1

$ nix-env --dry-run -j 4 --show-trace -i --keep-going --keep-failed -f ~/src/nixpkgs/ -A pkgs.firefox-bin 2>&1 
(dry run; not doing anything)
replacing old ‘firefox-bin-44.0’
installing ‘firefox-bin-44.0’
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘firefox-bin-44.0’ at ~/src/nixpkgs/pkgs/applications/networking/browsers/firefox/wrapper.nix:55:10:
while evaluating the attribute ‘src’ of the derivation ‘firefox-bin-unwrapped-44.0’ at ~/src/nixpkgs/pkgs/applications/networking/browsers/firefox-bin/default.nix:63:3:
unknown hash algorithm ‘sha512’
```

Old Nix 1.10 is called from somewhere?
