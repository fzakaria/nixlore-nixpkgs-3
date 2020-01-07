From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoipupdate: Init the module
Date: Tue, 07 Jan 2020 21:57:26 +0000
Message-ID: <73767.rc363971127@nixpkgs.nixlore.dev>
In-Reply-To: <73767.patch.1e4bd712662c@nixpkgs.nixlore.dev>
References: <73767@nixpkgs.nixlore.dev> <73767.patch.1e4bd712662c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73767#discussion_r363971127
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -0,0 +1,87 @@
> [...]
> +        PrivateDevices = true;
> +        ProtectKernelTunables = true;
> +        ProtectKernelModules = true;
> +        ProtectControlGroups = true;
> +        StateDirectory = "GeoIP";
> +        StateDirectoryMode = "0755";
> +
> +        User = "geoipupdate";

Does `DynamicUser` work? That would be preferable over creating a persistent user.
