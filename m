From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: add NixOS module
Date: Fri, 23 Feb 2018 13:57:03 +0000
Message-ID: <33523.rc170256758@nixpkgs.nixlore.dev>
In-Reply-To: <33523.rc160031277@nixpkgs.nixlore.dev>
References: <33523@nixpkgs.nixlore.dev> <33523.rc160031277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33523#discussion_r170256758
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +    systemd.services.weechat = {
> +      environment.WEECHAT_HOME = cfg.root;
> +      serviceConfig = {
> +        User = "weechat";
> +        Group = "weechat";
> +      };
> +      script = "exec ${pkgs.screen}/bin/screen -D -m ${pkgs.weechat}/bin/weechat";

Ideally, Weechat should be patched so that this hack is not required. It would be enough to strip ncurses initialization and run weechat without printing anything to terminal.
