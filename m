From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos gerrit module
Date: Fri, 27 Mar 2020 17:49:28 +0000
Message-ID: <82929.rc399440018@nixpkgs.nixlore.dev>
In-Reply-To: <82929.rc394997109@nixpkgs.nixlore.dev>
References: <82929@nixpkgs.nixlore.dev> <82929.rc394997109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82929#discussion_r399440018
X-GitHub-Login: edef1c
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

By "in-band signalling", I mean that data and framing information aren't kept separate — I should be able to express an attribute named `"foo.bar"` distinctly from a nested attribute set `foo.bar`. Just joining and splitting the strings without an escaping mechanism doesn't work for that. My prior implementation did not have this issue.
