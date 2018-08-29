From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 29 Aug 2018 16:20:41 +0000
Message-ID: <45728.rc213745189@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc213718929@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc213718929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r213745189
X-GitHub-Login: timokau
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

Oh so the sed script is replacing the nothing at the beginning of each line with a literal `*`. I thought that was some kind of special syntax or something. We could do the same with the `/`, I'm unsure about that though. Should be fine either way as long as the expected format is documented.
