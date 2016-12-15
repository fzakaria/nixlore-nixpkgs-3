From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: write our hostname to /etc/hosts
Date: Thu, 15 Dec 2016 23:23:18 +0000
Message-ID: <18183.rc92722615@nixpkgs.nixlore.dev>
In-Reply-To: <18183.patch.dd4fcb1d8997@nixpkgs.nixlore.dev>
References: <18183@nixpkgs.nixlore.dev> <18183.patch.dd4fcb1d8997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18183#discussion_r92722615
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
> @@ -10,6 +10,22 @@ let
>    inherit (config.services.samba) nsswins;
>    ldap = (config.users.ldap.enable && config.users.ldap.nsswitch);
>  
> +  hostArray = with lib; [

`with lib;` is unnecessary here.
