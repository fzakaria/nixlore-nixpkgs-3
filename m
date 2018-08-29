From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 29 Aug 2018 15:09:59 +0000
Message-ID: <45728.rc213718025@nixpkgs.nixlore.dev>
In-Reply-To: <45728.patch.18d419141df4@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.patch.18d419141df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r213718025
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,103 @@
> [...]
> +      pathConfig = {
> +        PathExists = "${cfg.root}/weechat_fifo";
> +        Unit = "weechat-apply-init.service";
> +      };
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +
> +    services.weechat.init = mkIf (builtins.length cfg.scripts != 0) (concatStringsSep "\n"

Is this mkif really necessary? Wouldn't it just be an empty string in the case of length 0?
