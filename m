From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Thu, 11 Feb 2021 15:38:50 +0000
Message-ID: <84115.rc574601854@nixpkgs.nixlore.dev>
In-Reply-To: <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r574601854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,50 @@
> [...]
> +      # };
> +      systemd.services.languagetool-http = {
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig.ExecStart = 
> +          "${pkgs.languagetool}/bin/languagetool-http-server ${cli.toGNUCommandLineShell {} cfg.args}";
> +      };
> +    };
> +}

Missing final new line.
