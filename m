From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 10:18:04 +0000
Message-ID: <68327.rc322165860@nixpkgs.nixlore.dev>
In-Reply-To: <68327.rc322075142@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.rc322075142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322165860
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,273 @@
> [...]
> +    };
> +
> +    users.groups = {
> +      moin = {};
> +      "${config.services.uwsgi.group}".members = mkIf isNginxUwsgi [ config.services.nginx.user ];
> +    };
> +
> +    environment.systemPackages = [ moinCliWrapper ];

If this package provides commands required to manage the application then generally that is seen as justification to add the package to the system, especially in the case where specific configuration is required.
