From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Distribute `nixos-rebuild` with non-nixos nix distribution
Date: Thu, 26 Jul 2018 21:01:19 +0000
Message-ID: <44135.c408233899@nixpkgs.nixlore.dev>
In-Reply-To: <44135@nixpkgs.nixlore.dev>
References: <44135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44135#issuecomment-408233899
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's interesting to you, `nixos` was recently exposed as a top level attribute, so you could do
```
nix-build -E 'let pkgs = import <nixpkgs> {}; in (pkgs.nixos {}).nixos-rebuild'
```
