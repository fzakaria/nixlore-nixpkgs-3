From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.wee-slack: 2.4.0 -> 2.5.0
Date: Thu, 26 Mar 2020 03:10:45 +0000
Message-ID: <83339.rc398293233@nixpkgs.nixlore.dev>
In-Reply-To: <83339.rc398079550@nixpkgs.nixlore.dev>
References: <83339@nixpkgs.nixlore.dev> <83339.rc398079550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83339#discussion_r398293233
X-GitHub-Login: bdesham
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

Good idea! I’ve updated the PR. I believe it’s still necessary to use `substituteInPlace`, based on what I see being done in other derivations, but at least now the entire build will fail if the patch doesn’t apply cleanly.
