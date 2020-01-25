From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnscrypt-proxy2 service: init
Date: Sat, 25 Jan 2020 16:23:07 +0000
Message-ID: <72815.rc370942044@nixpkgs.nixlore.dev>
In-Reply-To: <72815.rc368727444@nixpkgs.nixlore.dev>
References: <72815@nixpkgs.nixlore.dev> <72815.rc368727444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72815#discussion_r370942044
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -585,7 +585,7 @@
>    ./services/networking/dhcpd.nix
>    ./services/networking/dnscache.nix
>    ./services/networking/dnschain.nix
> -  ./services/networking/dnscrypt-proxy.nix

I think it would be more useful in `rename.nix`, because since https://github.com/NixOS/nixpkgs/pull/76857 such `imports` can be removed recursively, meaning if it were defined in `dnscrypt-proxy2.nix` and you'd disable that module, the module deprecation warning would also be disabled, which doesn't make much sense.
