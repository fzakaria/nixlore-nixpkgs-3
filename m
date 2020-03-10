From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: do not strip modSha256 from derivation
Date: Tue, 10 Mar 2020 01:31:24 +0000
Message-ID: <82027.rc390048010@nixpkgs.nixlore.dev>
In-Reply-To: <82027.rc389922629@nixpkgs.nixlore.dev>
References: <82027@nixpkgs.nixlore.dev> <82027.rc389922629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82027#discussion_r390048010
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -37,7 +37,7 @@
>  with builtins;
>  
>  let
> -  args = removeAttrs args' [ "overrideModAttrs" "modSha256" "disabled" ];
> +  args = removeAttrs args' [ "overrideModAttrs" "disabled" ];

I don't think so, because `overrideModAttrs` is a hook that allows you to clobber upstream's package definition in your local overlay, not something that's used off-the-shelf in the standard NixPkgs.

The only reason you'd want `overrideModAttrs` exposed is if you were going to compose multiple overlays with the second one extending the customizations done in the first one, but at that point you might as well just merge the overlays (as indeed you have to do in Python packages).  

I'm inclined to leave it hidden for now on that rationale, but confess I don't know about the golang nix ecosystem in great depth.
