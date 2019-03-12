From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Tue, 12 Mar 2019 11:44:18 +0000
Message-ID: <56719.rc264637349@nixpkgs.nixlore.dev>
In-Reply-To: <56719.rc264615356@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.rc264615356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r264637349
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,130 @@
> [...]
> +        RuntimeDirectory = "miniflux";
> +        RuntimeDirectoryMode = "0700";
> +        EnvironmentFile = [
> +          "${cfg.adminCredentialsFile}"
> +          "-/run/miniflux/admin-credentials"
> +        ];
> +      };
> +      unitConfig.JoinsNamespaceOf = "postgresql.service";

As a final request... if join namespace of is no longer required I think you can use dynamic user which would be great.
