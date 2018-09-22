From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: use `nix build` and `nix copy`
Date: Sat, 22 Sep 2018 11:22:21 +0000
Message-ID: <45919.c423737333@nixpkgs.nixlore.dev>
In-Reply-To: <45919@nixpkgs.nixlore.dev>
References: <45919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45919#issuecomment-423737333
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into gating it behind an env var, but it's awkward because the valid arguments are different for `nix-build`/`nix build`.

I also noticed that this is a behaviour change: because it's passing `--out-link` explicitly in order to get the result of the build and then cleaning it up, `nixos-rebuild test` etc. won't produce output links any more. This seems bad.
