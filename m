From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: do not strip modSha256 from derivation
Date: Mon, 09 Mar 2020 19:49:06 +0000
Message-ID: <82027.rc389922629@nixpkgs.nixlore.dev>
In-Reply-To: <82027.patch.a4235697d6b1@nixpkgs.nixlore.dev>
References: <82027@nixpkgs.nixlore.dev> <82027.patch.a4235697d6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82027#discussion_r389922629
X-GitHub-Login: kalbasit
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

By this logic, shouldn't we expose `overrideModAttrs` as well? `disabled` seems the only one that fits the "hidden implementation detail".
