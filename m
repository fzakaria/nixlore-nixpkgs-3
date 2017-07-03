From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: check case of multiple keyboard layouts
Date: Mon, 03 Jul 2017 05:12:28 +0000
Message-ID: <26984.rc125210612@nixpkgs.nixlore.dev>
In-Reply-To: <26984.patch.00d328be1327@nixpkgs.nixlore.dev>
References: <26984@nixpkgs.nixlore.dev> <26984.patch.00d328be1327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26984#discussion_r125210612
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -651,22 +651,31 @@ in
> [...]
> -        $layout
> +        ''${missing[@]}
> 
> -      Set \`services.xserver.layout' to the name of an existing keyboard
> -      layout (check $xkbDir/rules/base.lst for options).
> +      Set \`services.xserver.layout' to include only names of
> +      existing keyboard layouts (check $xkbDir/rules/base.lst
> +      for options).

We probably should just use echo here, so the lines wrap around the actual line width of the users terminal, because `$xkbDir` clearly stands out in length here and might be confusing if you just glimpse over it.
