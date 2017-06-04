From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: refactor to generalize Erlang/OTP derivations
Date: Sun, 04 Jun 2017 19:57:23 +0000
Message-ID: <26381.rc120019204@nixpkgs.nixlore.dev>
In-Reply-To: <26381.patch.96f4cac65901@nixpkgs.nixlore.dev>
References: <26381@nixpkgs.nixlore.dev> <26381.patch.96f4cac65901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26381#discussion_r120019204
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5949,93 +5949,22 @@ with pkgs;
> [...]
> -  lfe = callPackage ../development/interpreters/lfe { };
> +  beam = callPackage ./beam-packages.nix { };
> +
> +  inherit (beam.interpreters)
> +    erlang erlang_odbc erlang_javac erlang_odbc_javac
> +    elixir
> +    lfe
> +    erlangR16 erlangR16_odbc

Do we really have to expose all these versions toplevel? See https://github.com/NixOS/nixpkgs/issues/24047#issuecomment-287640286.
