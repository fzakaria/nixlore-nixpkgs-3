From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Build Failure]: Unable to build in texlive from scratch to a custom NIX_STORE
Date: Sat, 22 Sep 2018 11:41:12 +0000
Message-ID: <47157.c423738326@nixpkgs.nixlore.dev>
In-Reply-To: <47157@nixpkgs.nixlore.dev>
References: <47157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47157#issuecomment-423738326
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I am unable to reproduce with the information given:
```
$ nix-env -f '' -iA texlive
error: attribute 'texlive' in selection path 'texlive' not found
```

Please paste the result of `nix-shell -p nix-info --run "nix-info -m"`  so we have information about your system, and explain what your custom setup looks like (do you set nix-related environment variables? do you have a custom `nix.conf` etc.).

Also please note that the `texlive` attribute is not a single installable package but an attribute set containing many texlive-related derivations. It is not meant to be installed like you tried to. You would typically install  texlive using a certain package collection, see https://nixos.org/nixpkgs/manual/#sec-language-texlive.
