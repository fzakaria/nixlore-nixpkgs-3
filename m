From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Wed, 09 Aug 2023 18:38:17 +0000
Message-ID: <49862.rc1289038094@nixpkgs.nixlore.dev>
In-Reply-To: <49862.r1570314842@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev> <49862.r1570314842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#discussion_r1289038094
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -11,6 +11,14 @@ let
> [...]
>    in {
>  
> +    # Configuration of lib, can be set by doing
> +    #   lib.extend (self: super: { config = ...; })
> +    # One can get this value through `lib.config`. The Nixpkgs configuration
> +    # will be passed like this.
> +    config = {
> +      nameSourcesPrettily = false;

If at all this should be in a separate PR with appropriate justification, tests and documentation.
And I'm also not a big fan of this because it makes `lib` functions impure in a way: `lib.foo` can change behavior based on `config` without taking it as an argument.
