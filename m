From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Sun, 16 Feb 2020 02:45:53 +0000
Message-ID: <75584.rc379870749@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc379870376@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc379870376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r379870749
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

Oh, didn't see that. Other than Nix not printing floats with many decimals, what's the problem with this? Having this case supported here will make things a lot easier, and I don't think there's a case where it can cause harm.
