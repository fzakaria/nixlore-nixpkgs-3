From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] roon-server: disable DynamicUser
Date: Thu, 08 Aug 2019 20:02:20 +0000
Message-ID: <66291.rc312218427@nixpkgs.nixlore.dev>
In-Reply-To: <66291.rc311745993@nixpkgs.nixlore.dev>
References: <66291@nixpkgs.nixlore.dev> <66291.rc311745993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66291#discussion_r312218427
X-GitHub-Login: infinisil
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

Actually, I believe systemd sets the group to be the primary group of the user by default. But I also prefer having it set here
