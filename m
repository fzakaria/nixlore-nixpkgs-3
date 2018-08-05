From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackpoint: Make the device name configurable
Date: Sun, 05 Aug 2018 22:09:48 +0000
Message-ID: <44058.rc207749966@nixpkgs.nixlore.dev>
In-Reply-To: <44058.patch.0ef3119c6953@nixpkgs.nixlore.dev>
References: <44058@nixpkgs.nixlore.dev> <44058.patch.0ef3119c6953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44058#discussion_r207749966
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/trackpoint.nix b/nixos/modules/tasks/trackpoint.nix
> @@ -55,6 +55,15 @@ with lib;
> [...]
>        };
>  
> +      device = mkOption {
> +        default = "TPPS/2 IBM TrackPoint";
> +        type = types.string;
> +        description = ''
> +          The device name of the trackpoint. You can check with xinput.
> +          Some newer devices (example x1c6) use "TPPS/2 Elan TrackPoint";

And here it should be a "." at the end.
