From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 06:59:33 +0000
Message-ID: <66346.rc312350991@nixpkgs.nixlore.dev>
In-Reply-To: <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r312350991
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kippo.nix b/nixos/modules/services/networking/kippo.nix
> @@ -26,22 +26,22 @@ rec {
> [...]
> -        type = types.string;
> +        type = types.str;
>          description = ''Path of read/write files needed for operation and configuration.'';
>        };
>        logPath = mkOption {
>          default = "/var/log/kippo";
> -        type = types.string;
> +        type = types.str;

see https://github.com/NixOS/nixpkgs/pull/66346/files#r312350479
