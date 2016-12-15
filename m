From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: make timesyncd the new default
Date: Thu, 15 Dec 2016 08:42:14 +0000
Message-ID: <21160.rc92565212@nixpkgs.nixlore.dev>
In-Reply-To: <21160.patch.d48a8956a8e9@nixpkgs.nixlore.dev>
References: <21160@nixpkgs.nixlore.dev> <21160.patch.d48a8956a8e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21160#discussion_r92565212
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -34,20 +34,15 @@ in
> [...]
>        servers = mkOption {
> -        default = [
> -          "0.nixos.pool.ntp.org"
> -          "1.nixos.pool.ntp.org"
> -          "2.nixos.pool.ntp.org"
> -          "3.nixos.pool.ntp.org"
> -        ];
> +        default = config.services.timesyncd.servers;

Might be good to abstract over which service implements the time service by having an option like `networking.timeServers`.
