From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 29 Aug 2018 15:45:02 +0000
Message-ID: <45728.rc213732370@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc213718929@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc213718929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r213732370
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +    services.weechat.init = mkIf (builtins.length cfg.scripts != 0) (concatStringsSep "\n"
> +      (map (script: "/script load ${script.script}/${script.name}\n") cfg.scripts));
> +
> +    systemd.services.weechat-apply-init = let
> +      initFile = pkgs.writeText "weechat-init" cfg.init;
> +    in {
> +      script = "sed 's/^/*/' ${initFile} > ${cfg.root}/weechat_fifo";

according to the docs (https://weechat.org/files/doc/stable/weechat_user.en.html#fifo_plugin), the `*` at the beginning of a string is needed when passing commands to weechat through `weechat_fifo`. This was actually introduced in the previous commit I didn't author, but it's more convenient to type `/cmd args...` without the star at the beginning.
