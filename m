From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/environment: make default shell aliases overridable
Date: Wed, 09 Aug 2017 13:14:37 +0000
Message-ID: <28072.rc132179226@nixpkgs.nixlore.dev>
In-Reply-To: <28072.patch.d0511d242889@nixpkgs.nixlore.dev>
References: <28072@nixpkgs.nixlore.dev> <28072.patch.d0511d242889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28072#discussion_r132179226
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -106,15 +106,22 @@ in
> [...]
> -      default = {};
> +    environment.shellAliases = mkOption rec {
> +      default = {
> +        ls = "ls --color=tty";
> +        ll = "ls -l";
> +        l  = "ls -alh";
> +      };
>        example = { ll = "ls -l"; };

Maybe something other than a default could be used here, e.g. `example = { gst = "git status"; }`
