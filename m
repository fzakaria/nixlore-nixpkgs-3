From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux (and possibly others): missing man-pages when installed via nix-shell
Date: Thu, 16 Jun 2022 14:23:41 +0000
Message-ID: <25483.c1157720962@nixpkgs.nixlore.dev>
In-Reply-To: <25483@nixpkgs.nixlore.dev>
References: <25483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25483#issuecomment-1157720962
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `nix shell`

```
$ man feh
No manual entry for feh
$ nix shell nixpkgs#feh --command man feh && echo worked
worked
```

May have been fixed by https://github.com/NixOS/nix/pull/6426

we add man to `outputsToInstall` automatically in https://github.com/NixOS/nixpkgs/blob/fe306509ced63cdd09c958ba3edb3b3e40d53a09/pkgs/stdenv/generic/make-derivation.nix#L425-L429

```
nix-repl> feh.meta.outputsToInstall
[ "out" "man" ]
```
