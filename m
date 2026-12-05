From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/freshrss: add Apache and OIDC support
Date: Sat, 05 Dec 2026 15:21:25 +0000
Message-ID: <595963.rc4811649499@nixpkgs.nixlore.dev>
In-Reply-To: <595963.patch.8ab29ca6f057@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev> <595963.patch.8ab29ca6f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963#discussion_r4811649499
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205152125.PrsAhzGewbYyTQ20YM49UgMX4FlX8CiSTa4Q24zKMKQ@z>

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -169,19 +171,22 @@ in
>        type = types.enum [
>          "nginx"
>          "caddy"
> +        "httpd"

Please add a NixOS test for httpd, and for the OIDC auth (a similar httpd oidc test exists here: nixos/tests/filesender/auth-oidc.nix).
