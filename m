From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] tree-wide: nixos: /var/run -> /run
Date: Wed, 12 Dec 2018 20:17:31 +0000
Message-ID: <51918.rc241170363@nixpkgs.nixlore.dev>
In-Reply-To: <51918.rc241148117@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev> <51918.rc241148117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918#discussion_r241170363
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -76,7 +76,7 @@ in {
>  
>      prunePaths = mkOption {
>        type = listOf path;
> -      default = ["/tmp" "/var/tmp" "/var/cache" "/var/lock" "/var/run" "/var/spool" "/nix/store"];
> +      default = ["/tmp" "/run" "/var/tmp" "/var/cache" "/var/lock" "/var/run" "/var/spool" "/nix/store"];

Ah, `lock` is part of `run`. Looked it up, yes indeed.
