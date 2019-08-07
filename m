From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] roon-server: disable DynamicUser
Date: Wed, 07 Aug 2019 20:21:41 +0000
Message-ID: <66291.rc311745993@nixpkgs.nixlore.dev>
In-Reply-To: <66291.patch.9fec6dfa39e3@nixpkgs.nixlore.dev>
References: <66291@nixpkgs.nixlore.dev> <66291.patch.9fec6dfa39e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66291#discussion_r311745993
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/roon-server.nix b/nixos/modules/services/audio/roon-server.nix
> @@ -33,9 +47,7 @@ in {
>        serviceConfig = {
>          ExecStart = "${pkgs.roon-server}/opt/start.sh";
>          LimitNOFILE = 8192;
> -        DynamicUser = true;
> -        SupplementaryGroups = "audio";
> -        StateDirectory = name;
> +        User = cfg.user;

Don't forget `Group = cfg.group;`!
