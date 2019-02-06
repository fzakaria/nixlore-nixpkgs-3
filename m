From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.6.1 -> 3.9.0
Date: Wed, 06 Feb 2019 14:24:15 +0000
Message-ID: <54115.rc254289781@nixpkgs.nixlore.dev>
In-Reply-To: <54115.patch.d4b243905f21@nixpkgs.nixlore.dev>
References: <54115@nixpkgs.nixlore.dev> <54115.patch.d4b243905f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54115#discussion_r254289781
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
> @@ -23,19 +23,18 @@ let
> [...]
> -        rebar3-open = callPackage ../tools/build-managers/rebar3 {
> -          hermeticRebar3 = false;
> -        };
> -        rebar3 = callPackage ../tools/build-managers/rebar3 {
> -          hermeticRebar3 = true;
> -        };
> +        rebar3-open = callPackage ../tools/build-managers/rebar3 { };
> +        rebar3 = callPackage ../tools/build-managers/rebar3 { };

These need the `hermeticRebar3` option. It defaults to true, which means `rebar3-open` and `rebar3` are now the same things. And users of `rebar3-open` will be unable to download packages from hex because it is hermetic.
