From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Fri, 13 Dec 2019 01:41:21 +0000
Message-ID: <72060.rc357452055@nixpkgs.nixlore.dev>
In-Reply-To: <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r357452055
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -0,0 +1,151 @@
> [...]
> +              description = "Options to pass to zfs send";
> +            };
> +
> +            recvOptions = mkOption {
> +              type = types.separatedString " ";
> +              default = "";
> +              example = "ux recordsize o compression=lz4";
> +              description = "Options to pass to zfs recv";

These could also use a bit more doc on the format, or a reference to the manual
