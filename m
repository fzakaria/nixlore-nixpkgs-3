From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: Make verbose logging deactivatable.
Date: Mon, 06 Mar 2017 17:14:48 +0000
Message-ID: <23559.rc104468865@nixpkgs.nixlore.dev>
In-Reply-To: <23559.rc104446469@nixpkgs.nixlore.dev>
References: <23559@nixpkgs.nixlore.dev> <23559.rc104446469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23559#discussion_r104468865
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -102,6 +102,22 @@ in
>            Method to determine the IP address to send to the dynamic DNS provider.
>          '';
>        };
> +
> +      verbose = mkOption {
> +        default = true;

Might be that it also depends on which dynamic DNS provider you use. It might log more for others…
