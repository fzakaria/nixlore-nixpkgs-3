From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: add NixOS module
Date: Sat, 06 Jan 2018 17:56:54 +0000
Message-ID: <33523.rc160031190@nixpkgs.nixlore.dev>
In-Reply-To: <33523.patch.ab2f4eb7b3fe@nixpkgs.nixlore.dev>
References: <33523@nixpkgs.nixlore.dev> <33523.patch.ab2f4eb7b3fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33523#discussion_r160031190
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,69 @@
> [...]
> +    systemd.services.weechat-apply-init = let
> +      initFile = pkgs.writeText "weechat-init" cfg.init;
> +    in {
> +      script = "sed 's/^/*/' ${initFile} > ${cfg.root}/weechat_fifo";
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = "weechat";
> +	Group = "weechat";

the indention seems off here
