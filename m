From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.wee-slack: 2.4.0 -> 2.5.0
Date: Wed, 25 Mar 2020 18:30:01 +0000
Message-ID: <83339.rc398079550@nixpkgs.nixlore.dev>
In-Reply-To: <83339.patch.a2d9581ac8fb@nixpkgs.nixlore.dev>
References: <83339@nixpkgs.nixlore.dev> <83339.patch.a2d9581ac8fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83339#discussion_r398079550
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix b/pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix
> @@ -21,11 +21,18 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace wee_slack.py --replace \

Could you make this a patch instead? This way we will not silently break it, when upgrading wee slack in future. Thanks!
