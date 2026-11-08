From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 11:51:39 +0000
Message-ID: <543034.rc4506106044@nixpkgs.nixlore.dev>
In-Reply-To: <543034.patch.6f4d14e8ded5@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.patch.6f4d14e8ded5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4506106044
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108115139.F2j_5YY67CRWMiinsLidpVsDNp7gkXxq5yfxgMPeJ0E@z>

> diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
> @@ -0,0 +1,140 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.services.networking.isponsorblocktv;

Should this be `config.services.isponsorblocktv`?
Most of the services in the networking folder don't have `networking` in their option.
