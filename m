From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: export generic builder
Date: Wed, 13 Feb 2019 10:27:43 +0000
Message-ID: <55636.rc256332307@nixpkgs.nixlore.dev>
In-Reply-To: <55636.patch.7297606ff7b2@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev> <55636.patch.7297606ff7b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636#discussion_r256332307
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -198,6 +198,10 @@ let
>      ) args; in self;
>  
>  in {
> +  ruby_build_generic = { version, ... } @ args: generic (args // {

```suggestion
  mkRuby = { version, ... } @ args: generic (args // {
```
`mk` or `build` are the name prefixes that are generally used by that produce derivations.

It would be nice is mkRuby could also be used subsequently below to make it clear how to use it.
