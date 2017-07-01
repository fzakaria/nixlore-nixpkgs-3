From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: check case of multiple keyboard layouts
Date: Sat, 01 Jul 2017 09:38:59 +0000
Message-ID: <26984.rc125159360@nixpkgs.nixlore.dev>
In-Reply-To: <26984.rc125146763@nixpkgs.nixlore.dev>
References: <26984@nixpkgs.nixlore.dev> <26984.rc125146763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26984#discussion_r125159360
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -651,25 +651,33 @@ in
> [...]
> -      Set \`services.xserver.layout' to the name of an existing keyboard
> -      layout (check $xkbDir/rules/base.lst for options).
> +      Set \`services.xserver.layout' to include only names of
> +      existing keyboard layouts (check $xkbDir/rules/base.lst
> +      for options).
> 
>        EOF
> -      exit 1

Isn't necessary, the build will fail because it didn't produce `$out`. I suppose it's better to have it explicit rather than implicit though, so I'll put it back.
