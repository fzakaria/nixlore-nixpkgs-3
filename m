From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: refactor to generalize Erlang/OTP derivations
Date: Sun, 04 Jun 2017 20:18:27 +0000
Message-ID: <26381.rc120019779@nixpkgs.nixlore.dev>
In-Reply-To: <26381.rc120019204@nixpkgs.nixlore.dev>
References: <26381@nixpkgs.nixlore.dev> <26381.rc120019204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26381#discussion_r120019779
X-GitHub-Login: gleber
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

Probably not, but let's leave these two aspects separate. I want this PR to be purely a refactoring.
