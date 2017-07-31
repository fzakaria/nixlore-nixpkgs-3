From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules sks-keyserver and pgpkeyserver-lite web frontend
Date: Mon, 31 Jul 2017 09:47:35 +0000
Message-ID: <27515.rc130311968@nixpkgs.nixlore.dev>
In-Reply-To: <27515.rc130291741@nixpkgs.nixlore.dev>
References: <27515@nixpkgs.nixlore.dev> <27515.rc130291741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27515#discussion_r130311968
X-GitHub-Login: globin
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

I'd keep in simple and use `lib.head hkpAddress`, if problems arise this can be expanded to something more complex.
