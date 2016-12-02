From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Fri, 02 Dec 2016 17:33:03 +0000
Message-ID: <19529.rc90684660@nixpkgs.nixlore.dev>
In-Reply-To: <19529.rc90368307@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.rc90368307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90684660
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/glance.nix b/nixos/modules/virtualisation/glance.nix
> @@ -0,0 +1,199 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.virtualisation.glance;
> +  commonConf = ''
> +    [database]
> +    connection = mysql://glance:${cfg.dbPassword}@${cfg.dbHost}/glance

It's the best when mysql client uses mysql client config files only. They allow `!include`, and thus you could have non-sensitive parameters in a "public" file and secret file included in it.
