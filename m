From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos gerrit module
Date: Thu, 19 Mar 2020 17:01:35 +0000
Message-ID: <82929.rc395180508@nixpkgs.nixlore.dev>
In-Reply-To: <82929.rc394997109@nixpkgs.nixlore.dev>
References: <82929@nixpkgs.nixlore.dev> <82929.rc394997109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82929#discussion_r395180508
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -126,6 +126,44 @@ rec {
> [...]
>        mapAttrsToStringsSep "\n" mkSection attrsOfAttrs;
>  
> +  /* Generate a git-config file from an attrset.
> +   */
> +  toGitINI = attrs:
> +    with builtins;
> +    let
> +      # create [section "subsection"] keys from "section.subsection" attrset names

My bad, I am not familiar with the meaning of "in-band signalling". Did you mean that the comment should be moved up to the function definition? If yes then I agree :)
