From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Mon, 26 Jun 2017 21:03:57 +0000
Message-ID: <26716.rc124121671@nixpkgs.nixlore.dev>
In-Reply-To: <26716.rc124075939@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.rc124075939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r124121671
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
> @@ -37,9 +37,23 @@ let
> [...]
> +        elixir = elixir-1_4;
> +
> +        elixir-1_5 = lib.callElixir ../interpreters/elixir/1.5.nix "18" {
> +                       inherit rebar erlang;
> +                       debugInfo = true;
> +                     };
> +
> +        elixir-1_4 = lib.callElixir ../interpreters/elixir/1.4.nix "18" {

Yes, I mean adding an argument and asserting it [here](https://github.com/NixOS/nixpkgs/pull/26716/files#diff-3885c55c990cee7fd6033e2f70fbe734R5) then it's contained in the elixir builder. And if elixir16 would only work with R19 it could specify it [here](https://github.com/NixOS/nixpkgs/pull/26716/files#diff-3272a642671bdb3d9acba450e3e56845R4) along with it's version, etc.
