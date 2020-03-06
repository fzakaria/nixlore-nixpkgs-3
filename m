From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Fri, 06 Mar 2020 15:14:20 +0000
Message-ID: <75584.rc388960049@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc379870376@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc379870376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r388960049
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

Well I need to show floats in this PR somehow. I guess if you're against it here I'll just have to put it somewhere else where it can be used by the functions.
