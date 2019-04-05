From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Fri, 05 Apr 2019 20:49:13 +0000
Message-ID: <56719.rc272739320@nixpkgs.nixlore.dev>
In-Reply-To: <56719.rc271726431@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.rc271726431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r272739320
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,97 @@
> [...]
> +        ExecStart = "${pkgs.miniflux}/bin/miniflux";
> +        ExecStartPre = "+${preStart}";
> +        DynamicUser = true;
> +        RuntimeDirectory = "miniflux";
> +        RuntimeDirectoryMode = "0700";
> +        EnvironmentFile = [
> +          "${toString cfg.adminCredentialsFile}"
> +          "-/run/miniflux/admin-credentials"

Done.
