From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos gerrit module
Date: Fri, 27 Mar 2020 18:12:32 +0000
Message-ID: <82929.rc399453410@nixpkgs.nixlore.dev>
In-Reply-To: <82929.rc394997109@nixpkgs.nixlore.dev>
References: <82929@nixpkgs.nixlore.dev> <82929.rc394997109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82929#discussion_r399453410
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

Hmm ok. I will take another look on monday then and make another PR
