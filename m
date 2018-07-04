From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Wed, 04 Jul 2018 00:18:26 +0000
Message-ID: <42748.rc199981714@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199981714
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,114 +89,541 @@ let
> [...]
> +      policyNameList = (attrNames cfg.ssl.policies);
> +      validPolicyNameList = ["legacy"] ++ policyNameList;
> +      validPolicyNameString = concatStringsSep ", " validPolicyNameList;
> +    in
> +
> +    mkIf cfg.enable {
> +      assertions = [
> +        { assertion = !(elem "legacy" policyNameList);

You could remove those parens because function application has a higher precedence than the `!` operator

I didn't think of this assertion, very nice :o

There's a nice list of all precedences in the wiki: https://nixos.wiki/wiki/Nix_Expression_Language#Operators :)
