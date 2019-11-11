From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Mon, 11 Nov 2019 14:05:50 +0000
Message-ID: <67507.rc344725240@nixpkgs.nixlore.dev>
In-Reply-To: <67507.patch.823d6698bb18@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.patch.823d6698bb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r344725240
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
> @@ -0,0 +1,427 @@
> [...]
> +  pkg = pkgs._3proxy;
> +  cfg = config.services._3proxy;
> +  optionalList = list:
> +    if list == [ ] then "*" else concatMapStringsSep "," toString list;
> +  configFile = if cfg.confFile != null then
> +    cfg.confFile
> +  else
> +    (pkgs.writeText "3proxy.conf" ''

Figured this out. Done.
