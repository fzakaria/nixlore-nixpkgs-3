From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] icinga2: init at 2.7.0
Date: Tue, 26 Sep 2017 12:29:08 +0000
Message-ID: <29577.rc141040351@nixpkgs.nixlore.dev>
In-Reply-To: <29577.rc140953162@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev> <29577.rc140953162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577#discussion_r141040351
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/icinga2.nix b/nixos/modules/services/monitoring/icinga2.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.icinga2;
> +  environment = pkgs.writeText "icinga-env" ''
> +    DAEMON=${pkgs.icinga2}/sbin/icinga2
> +    ICINGA2_CONFIG_FILE=/etc/icinga2/icinga2.conf

merely debugging trying to get the thing to run in the first place. My end goal is to have it be a src the user can define as say a git repository or tarball somewhere.
