From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 01:39:39 +0000
Message-ID: <19529.rc90368307@nixpkgs.nixlore.dev>
In-Reply-To: <19529.patch.ac110a1b6a34@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.patch.ac110a1b6a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90368307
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

passwords in nix store? I would prefer not.
