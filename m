From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Mon, 26 Jun 2017 20:58:34 +0000
Message-ID: <26716.rc124119892@nixpkgs.nixlore.dev>
In-Reply-To: <26716.rc124075939@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.rc124075939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r124119892
X-GitHub-Login: ankhers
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

Forgive me if I am misunderstanding your comment here. But that OTP version (`"18"`), is the minimum version required to build Elixir. It isn't the version to build Elixir with.
