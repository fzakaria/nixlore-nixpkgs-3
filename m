From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ccache: love and attention
Date: Tue, 29 Dec 2026 23:41:07 +0000
Message-ID: <592824.rc5092439999@nixpkgs.nixlore.dev>
In-Reply-To: <592824.rc5055713939@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev> <592824.rc5055713939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824#discussion_r5092439999
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ccache.nix b/nixos/modules/programs/ccache.nix
> @@ -7,6 +7,36 @@
> [...]
> +    if builtins.isBool value then
> +      lib.boolToString value
> +    else if builtins.isList value then
> +      builtins.concatStringsSep " " (map toString value)
> +    else
> +      toString value;
> +
> +  sloppinessEnum = lib.types.enum [

As the person signing up to do the maintenance, I'm not!

Eval time validation on fields that can be misspelled is nice; more NixOS options should have it. Far too easy to miss a character and not notice until the system has been built and deployed.
