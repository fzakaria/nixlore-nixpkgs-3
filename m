From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Tue, 12 Mar 2019 11:25:41 +0000
Message-ID: <56719.rc264630998@nixpkgs.nixlore.dev>
In-Reply-To: <56719.rc264615356@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.rc264615356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r264630998
X-GitHub-Login: bricewge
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

You're right, I seems to have missed this part of the docs:
> If the executable path is prefixed with "+" [...] the various file system namespacing options (such as PrivateDevices=, PrivateTmp=) are not applied to the invoked command line [...]

Thank you for your help on this PR, I learned quite a bit in the process.
