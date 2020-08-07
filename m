From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Fri, 07 Aug 2020 17:24:58 +0000
Message-ID: <48740.rc467172276@nixpkgs.nixlore.dev>
In-Reply-To: <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467172276
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,155 @@
> [...]
> +      systemd.services.mirakurun = {
> +        description = mirakurun.meta.description;
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" ];
> +        serviceConfig = {
> +          ExecStart = "${mirakurun}/bin/mirakurun";
> +          User = username;
> +          Group = groupname;

Could this work with `DynamicUser = true`? See https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md
