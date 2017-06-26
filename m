From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Mon, 26 Jun 2017 17:53:27 +0000
Message-ID: <26716.rc124075939@nixpkgs.nixlore.dev>
In-Reply-To: <26716.patch.cc09faa6fb30@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.patch.cc09faa6fb30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r124075939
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

I think it makes more sense to add the otp version as an optional argument for the elixir builder instead, then it could be overridden by the specific elixir expression if needed.
