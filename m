From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking.nix: make /etc/netgroup empty
Date: Fri, 13 Sep 2019 15:55:45 +0000
Message-ID: <68671.rc324258915@nixpkgs.nixlore.dev>
In-Reply-To: <68671.patch.a3ab66c56ee2@nixpkgs.nixlore.dev>
References: <68671@nixpkgs.nixlore.dev> <68671.patch.a3ab66c56ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68671#discussion_r324258915
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -37,6 +37,10 @@ in
>    ###### implementation
>  
>    config = mkIf cfg.enable {
> +    system.activationScripts.netgroup = ''
> +      touch /etc/netgroup

`systemd.tmpfiles.rules` is preferred here. If we ever want to manage this file or a user would it not be better to use `environment.etc."netgroup"`?
