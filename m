From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.6.1 -> 3.9.0
Date: Wed, 06 Feb 2019 14:35:15 +0000
Message-ID: <54115.rc254294250@nixpkgs.nixlore.dev>
In-Reply-To: <54115.rc254289781@nixpkgs.nixlore.dev>
References: <54115@nixpkgs.nixlore.dev> <54115.rc254289781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54115#discussion_r254294250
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

After going through it a little further, I see that you removed the hermetic patch, which means (I think) it now goes against how Nix is expecting things. It is free to download anything that it wants instead of you explicitly saying what the applications dependencies are. I would like someone with more knowledge than myself to say whether this is acceptable or not.
