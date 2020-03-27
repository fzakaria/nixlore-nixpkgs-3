From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quorum: init
Date: Fri, 27 Mar 2020 18:07:26 +0000
Message-ID: <83309.rc399450418@nixpkgs.nixlore.dev>
In-Reply-To: <83309.patch.870a6e262d33@nixpkgs.nixlore.dev>
References: <83309@nixpkgs.nixlore.dev> <83309.patch.870a6e262d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83309#discussion_r399450418
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quorum.nix b/nixos/modules/services/networking/quorum.nix
> @@ -0,0 +1,231 @@
> [...]
> +    users.users.${cfg.user} = {
> +      name = cfg.user;
> +      group = cfg.group;
> +      description = "Quorum daemon user";
> +      home = dataDir;
> +      isSystemUser = true;
> +    };
> +    users.groups.${cfg.group} = {

`users.groups.${cfg.group} = {}` 

should be enough.
