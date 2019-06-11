From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 11 Jun 2019 17:03:19 +0000
Message-ID: <61312.rc292563729@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc291504401@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc291504401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r292563729
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,301 @@
> [...]
> +
> +{
> +
> +  inherit options;
> +
> +  config = lib.modules.mkIf cfg.enable {
> +    inherit assertions;
> +    environment.systemPackages = [ pkgs.tsm-client ];

Please see my general comment.
