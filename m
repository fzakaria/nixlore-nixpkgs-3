From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Fri, 06 Mar 2020 17:13:49 +0000
Message-ID: <75584.rc389032547@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc379870376@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc379870376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r389032547
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -35,6 +35,7 @@ rec {
>            ("generators.mkValueStringDefault: " +
>             "${t} not supported: ${toPretty {} v}");
>      in   if isInt      v then toString v
> +    else if isFloat    v then toString v

As suggested by @emilazy on IRC, it's possible to detect when an inaccurate conversion would be done. Will do that and only then throw an error
