From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: disable withRemote by default
Date: Tue, 29 Dec 2026 20:45:16 +0000
Message-ID: <608913.rc5090929214@nixpkgs.nixlore.dev>
In-Reply-To: <608913.patch.1c83febfe63f@nixpkgs.nixlore.dev>
References: <608913@nixpkgs.nixlore.dev> <608913.patch.1c83febfe63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608913#discussion_r5090929214
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -149,7 +149,7 @@
>    withPolkit ? true,
>    withPortabled ? true,
>    withQrencode ? true,
> -  withRemote ? true,
> +  withRemote ? false,

I'm not sure if it's worth making this a tristate, where `true/false` is as it currently exists, and `"minimal"` sets `-Dremote=auto` without adding the `minihttpd` dep.
