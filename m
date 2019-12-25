From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Wed, 25 Dec 2019 22:53:42 +0000
Message-ID: <76185.rc361341008@nixpkgs.nixlore.dev>
In-Reply-To: <76185.r336388113@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.r336388113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361341008
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/uinput.nix b/nixos/modules/services/hardware/uinput.nix
> @@ -0,0 +1,28 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    boot.kernelModules = [ "uinput" ];
> +
> +    users.users.uinput = {
> +      group = "uinput";

I don't think this needs to be a user though. Just the group `uinput` would be better in this module and an `xow` user in the xow module that's part of that group.
