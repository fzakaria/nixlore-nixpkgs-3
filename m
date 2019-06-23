From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elixir_1_9: init at 1.9.0
Date: Sun, 23 Jun 2019 16:20:22 +0000
Message-ID: <63606.rc296488382@nixpkgs.nixlore.dev>
In-Reply-To: <63606.rc296453559@nixpkgs.nixlore.dev>
References: <63606@nixpkgs.nixlore.dev> <63606.rc296453559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63606#discussion_r296488382
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
> @@ -22,10 +22,8 @@ in
>  
>      buildInputs = [ erlang rebar makeWrapper ];
>  
> -    LOCALE_ARCHIVE = stdenv.lib.optionalString stdenv.isLinux

I'm sure also, even if it's not jet tested on my side.
This isn't necessary anymore since https://github.com/NixOS/nixpkgs/pull/54485 is merged.

With Elixir running within a `nix-shell` it is even enought to just set `LANG` - without `LC_TYPE`.
But as I once have read Elixir also looks on `LC_TYPE` I would leave it here for now.
We could test this and even remove `LANG` when https://github.com/NixOS/nixpkgs/pull/61202 is merged.
