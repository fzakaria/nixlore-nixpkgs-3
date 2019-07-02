From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 02 Jul 2019 09:06:25 +0000
Message-ID: <61312.rc299379036@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r299379036
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,358 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +

Please use 
```
inherit (lib) mkOption, strMatching,...;
inherit (builtins) ...;
```
lines, here. Using full-qualified names throughout the code affects readability a lot.
