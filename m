From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Sun, 14 Aug 2022 02:56:44 +0000
Message-ID: <84115.rc945221010@nixpkgs.nixlore.dev>
In-Reply-To: <84115.rc944411210@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.rc944411210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r945221010
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,73 @@
> [...]
> +        PrivateMounts = true;
> +        PrivateUsers = true;
> +        ProtectClock = true;
> +        PrivateNetwork = !cfg.public;
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +      };
> +    };
> +    users.users.langtool = {

I agree.
