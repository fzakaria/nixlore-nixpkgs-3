From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 18:47:03 +0000
Message-ID: <71300.c559209067@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559209067
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so the problem is linked with observations that was done in https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559186017.

doing the following fixed it:

```
$ export TERMINFO_DIRS=/nix/store/jnvkygqhci84rfgwlrbc2scf8p7mnfax-alacritty-0.3.3-terminfo/share/terminfo:$TERMINFO_DIRS
```

So the following link: `/run/current-system/sw/share/terminfo/a/alacritty -> /nix/store/zp8v7wkbplvmzyds87icn1rk070hizdc-ncurses-6.1-20190112/share/terminfo/a/alacritty` is erronous
