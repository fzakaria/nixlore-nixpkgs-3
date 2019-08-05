From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Mon, 05 Aug 2019 20:54:36 +0000
Message-ID: <55510.rc310787918@nixpkgs.nixlore.dev>
In-Reply-To: <55510.rc287606020@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.rc287606020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r310787918
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -0,0 +1,111 @@
> +{ config, lib, pkgs, services, ... }:
> +with lib;
> +let
> +  cfg = config.hardware.printers;
> +  ensurePrinter = p: ''
> +    ${pkgs.cups}/bin/lpadmin -p '${p.name}' -E ${optionalString (p.location != null) "-L '${p.location}'"} ${optionalString (p.description != null) "-D '${p.description}'"} -v '${p.deviceUri}' -m '${p.model}'

Learned how to write a multiline bash command. :+1:
