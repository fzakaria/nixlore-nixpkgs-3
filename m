From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Sat, 24 Jun 2017 09:56:16 +0000
Message-ID: <26716.rc123874599@nixpkgs.nixlore.dev>
In-Reply-To: <26716.patch.cc09faa6fb30@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.patch.cc09faa6fb30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r123874599
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
> @@ -37,9 +37,20 @@ let
>          buildMix = callPackage ./build-mix.nix {};
>  
>          # BEAM-based languages.
> -        elixir = if versionAtLeast (lib.getVersion erlang) "18"
> -                 then callPackage ../interpreters/elixir { debugInfo = true; }
> -                 else throw "Elixir requires at least Erlang/OTP R18.";
> +        elixir = defaultScope.elixir-1_4;

You can drop `default scope.` from all the new code if you add `rec` just before opening "{" of this block. This will also allow you to write `inherit rebar erlang;` instead of `erlang = ...;` and `rebar = ...;` inside args of `lib.callElixir`.

Another option is to replace `defaultScope.` with `self.`.

These have slightly different semantics, but in this case they _seem to be_ equivalent.
