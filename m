From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Change mkAliasOptionModule to use the priority for the alias
Date: Wed, 30 Jan 2019 23:11:06 +0000
Message-ID: <54528.rc252476694@nixpkgs.nixlore.dev>
In-Reply-To: <54528.patch.dcbd13631964@nixpkgs.nixlore.dev>
References: <54528@nixpkgs.nixlore.dev> <54528.patch.dcbd13631964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54528#discussion_r252476694
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/alias-with-priority-can-override.nix b/lib/tests/modules/alias-with-priority-can-override.nix
> @@ -32,7 +32,7 @@ with lib;
>  
>    imports = [
>      # Create an alias for the "enable" option.
> -    (mkAliasOptionModuleWithPriority [ "enableAlias" ] [ "enable" ])
> +    (mkAliasOptionModule [ "enableAlias" ] [ "enable" ])
>  
>      # Disable the aliased option, but with a default (low) priority so it

the comment says `with a default (low) priority`, but actual code is `enableAlias = lib.mkForce false;`
