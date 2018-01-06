From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: add NixOS module
Date: Sat, 06 Jan 2018 23:40:30 +0000
Message-ID: <33523.rc160037496@nixpkgs.nixlore.dev>
In-Reply-To: <33523.rc160031183@nixpkgs.nixlore.dev>
References: <33523@nixpkgs.nixlore.dev> <33523.rc160031183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33523#discussion_r160037496
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    users = {
> +      groups.weechat.gid = config.ids.gids.weechat;
> +      users.weechat = {
> +        createHome = true;
> +        group = "weechat";
> +	home = cfg.root;

I should configure my Emacs to not do that. Thanks.
