From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules sks-keyserver and pgpkeyserver-lite web frontend
Date: Mon, 31 Jul 2017 09:02:00 +0000
Message-ID: <27515.rc130302705@nixpkgs.nixlore.dev>
In-Reply-To: <27515.rc130291741@nixpkgs.nixlore.dev>
References: <27515@nixpkgs.nixlore.dev> <27515.rc130291741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27515#discussion_r130302705
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pgpkeyserver-lite.nix b/nixos/modules/services/web-apps/pgpkeyserver-lite.nix
> @@ -0,0 +1,76 @@
> [...]
> +      hkpAddress = builtins.concatStringsSep " " cfg.hkpAddress;
> +      hkpPort = builtins.toString cfg.hkpPort;
> +    in {
> +      "${cfg.hostname}" = {
> +        root = webPkg;
> +        locations = {
> +          "/pks".extraConfig = ''
> +            proxy_pass         http://${hkpAddress}:${hkpPort};

It does not, i wonder if it is applicable to just use the first of the given address list to proxy_pass directive. What's your opinion?
I just started that way because my use-case was done by setting services.sks.hkpAddress = ["0.0.0.0" "::"] and therefor i had to set  services.pgpkeyserver-lite.hkpAddress anyway and set it to single ["127.0.0.1"]
