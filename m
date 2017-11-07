From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Tue, 07 Nov 2017 21:03:15 +0000
Message-ID: <31358.rc149502497@nixpkgs.nixlore.dev>
In-Reply-To: <31358.patch.f2fb706d19a7@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev> <31358.patch.f2fb706d19a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#discussion_r149502497
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -598,21 +591,33 @@ in {
> [...]
>          chown -R ${cfg.user}:${cfg.group} ${cfg.statePath}/
>          chmod -R ug+rwX,o-rwx+X ${cfg.statePath}/
>  
> +        DBPASSWORD=$(cat ${cfg.databasePassword})
> +        SECRETKEY=$(cat ${cfg.secrets.secret})
> +        OTPKEY=$(cat ${cfg.secrets.otp})
> +        DBKEY=$(cat ${cfg.secrets.db})
> +        JWSKEY=$(${pkgs.jq}/bin/jq -Rs . ${cfg.secrets.jws} | sed -e 's,\\n,\\\\n,g')

What about other escape codes, should they exist in the string? I don't really know if they will, but it's really not obvious, at least to me. To be fair I'm not really sure what the JWS key is :)
