From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 29 Aug 2018 15:43:22 +0000
Message-ID: <45728.rc213731668@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc213718386@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc213718386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r213731668
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,103 @@
> [...]
> +        PathExists = "${cfg.root}/weechat_fifo";
> +        Unit = "weechat-apply-init.service";
> +      };
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +
> +    services.weechat.init = mkIf (builtins.length cfg.scripts != 0) (concatStringsSep "\n"
> +      (map (script: "/script load ${script.script}/${script.name}\n") cfg.scripts));

I'm not sure either, but you're right, it to avoid breaking scripts it might be helpful to use `mkBefore` to be absolutely sure :)
