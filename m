From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Sun, 31 Jul 2022 12:47:36 +0000
Message-ID: <84115.rc933982026@nixpkgs.nixlore.dev>
In-Reply-To: <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r933982026
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,80 @@
> [...]
> +        PrivateDevices = true;
> +        PrivateMounts = true;
> +        PrivateUsers = true;
> +        ProtectClock = true;
> +        PrivateNetwork = !cfg.public;
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +      };
> +      confinement = {

No services in NixOS use this. Please read [this](https://discourse.nixos.org/t/nixos-policy-regarding-systemd-confinement/18976). Drop this for now until consensus has been reached and this approach is accepted by the community.
