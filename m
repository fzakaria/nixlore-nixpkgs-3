From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bepasty: Kind of modernize the module
Date: Wed, 22 May 2019 13:42:23 +0000
Message-ID: <61883.rc286496081@nixpkgs.nixlore.dev>
In-Reply-To: <61883.patch.cb7f641b21b7@nixpkgs.nixlore.dev>
References: <61883@nixpkgs.nixlore.dev> <61883.patch.cb7f641b21b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61883#discussion_r286496081
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bepasty.nix b/nixos/modules/services/misc/bepasty.nix
> @@ -118,10 +105,15 @@ in
>      };
>    };
>  
> -  config = mkIf cfg.enable {
> +  config = mkIf (length (attrNames cfg.servers) > 0) {

how about: `cfg.server != {}` ?
