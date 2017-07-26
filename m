From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup tahoe module
Date: Wed, 26 Jul 2017 02:05:07 +0000
Message-ID: <25271.rc129468146@nixpkgs.nixlore.dev>
In-Reply-To: <25271.patch.caf0e76af2ac@nixpkgs.nixlore.dev>
References: <25271@nixpkgs.nixlore.dev> <25271.patch.caf0e76af2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25271#discussion_r129468146
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
> @@ -237,13 +237,13 @@ in
> [...]
>                '';
>              };
>              preStart = ''
> -              if [ \! -d ${nodedir} ]; then
> +              if [ ! -d ${lib.escapeShellArg nodedir} ]; then
>                  mkdir -p /var/db/tahoe-lafs
> -                tahoe create-introducer ${nodedir}
> +                tahoe create-introducer "{lib.escapeShellArg nodedir}

Typo?
