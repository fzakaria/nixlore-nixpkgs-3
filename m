From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freeradius : init - Added freeradius service
Date: Sun, 04 Feb 2018 10:49:53 +0000
Message-ID: <34587.rc165840430@nixpkgs.nixlore.dev>
In-Reply-To: <34587.patch.2a2e885cd0cd@nixpkgs.nixlore.dev>
References: <34587@nixpkgs.nixlore.dev> <34587.patch.2a2e885cd0cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34587#discussion_r165840430
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freeradius.nix b/nixos/modules/services/networking/freeradius.nix
> @@ -0,0 +1,77 @@
> [...]
> +    freeradiusService = cfg: optionalAttrs cfg.enable {
> +    freeradius = {
> +      description = "FreeRadius server";
> +      wantedBy = ["multi-user.target"];
> +      after = ["network-online.target"];
> +      requires = ["network-online.target"];
> +      preStart = ''
> +        ${cfg.configDir}/certs/bootstrap

Is the user supposed to provide that script?
