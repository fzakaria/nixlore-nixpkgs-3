From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Normalize bootstrapping
Date: Sat, 07 Jan 2017 15:46:41 +0000
Message-ID: <21415.rc95060380@nixpkgs.nixlore.dev>
In-Reply-To: <21415.patch.abaf790ea915@nixpkgs.nixlore.dev>
References: <21415@nixpkgs.nixlore.dev> <21415.patch.abaf790ea915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21415#discussion_r95060380
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -0,0 +1,54 @@
> [...]
> +  boot = { baseCase, stageFuns }: let
> +
> +    # Take the list and disallow custom overrides in all but the final stage,
> +    # and allow it in the final flag. Only defaults this boolean field if it
> +    # isn't already set.
> +    withAllowCustomOverrides = lib.lists.imap
> +      (index: stageFun: prevStage:
> +        { allowCustomOverrides = index == 1; } # first element, 1-indexed

This doesn't match the comment ("all but the final stage") if the list has the stages in order...
