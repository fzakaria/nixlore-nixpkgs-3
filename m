From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wechat-uos: 4.1.1.7 -> 4.1.13.23
Date: Sun, 06 Dec 2026 22:58:58 +0000
Message-ID: <585494.rc4819317953@nixpkgs.nixlore.dev>
In-Reply-To: <585494.patch.25e4d127c6b3@nixpkgs.nixlore.dev>
References: <585494@nixpkgs.nixlore.dev> <585494.patch.25e4d127c6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585494#discussion_r4819317953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206225858.xU93GsD1PkYgT8_2qNpU7YMIcdHcezKk93zJ0qTWrP0@z>

> diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
> @@ -182,6 +192,19 @@ let
>          runHook postInstall
>        '';
>  
> +      postInstall = ''
> +        appEx="$out/opt/apps/com.tencent.wechat/files/RadiumWMPF/runtime/WeChatAppEx"
> +        if [ -e "$appEx" ]; then

Please use native nix conditions when that file should exist, probably linux only?
