From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade causes high cpu and memory load
Date: Sun, 19 Jan 2020 21:20:52 +0000
Message-ID: <77971.c576048660@nixpkgs.nixlore.dev>
In-Reply-To: <77971@nixpkgs.nixlore.dev>
References: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971#issuecomment-576048660
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, you'll need to provide `--option fallback false`. The `nix` command introduced a bunch of options which can also be passed to `nixos-rebuild`. `nix` also supports the short forms like `--no-fallback`, but that's apparently not supported by `nixos-rebuild` :man_shrugging: 

Edit: agreed that it makes sense to at least have an easy toggle to limit the cpu/ram (might be sensible as a default too).
