From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 22:10:39 +0000
Message-ID: <19529.rc90548530@nixpkgs.nixlore.dev>
In-Reply-To: <19529.rc90368307@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.rc90368307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90548530
X-GitHub-Login: spinus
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

Oh, I have no merge power here, I'm only talking :-) You don't even have to listen to me :-) probably better to ask people who have merge power.

Personally I woudn't merge thing in that state. I agree it's really big. If I would be doing that, I would create separate PR for each service and than another PR for "top-level" service which configures smaller services.
