From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] dunst service: init [wip, stalled]
Date: Mon, 03 Oct 2016 20:52:40 +0000
Message-ID: <19183.rc81637409@nixpkgs.nixlore.dev>
In-Reply-To: <19183.rc81507845@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev> <19183.rc81507845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183#discussion_r81637409
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
> @@ -0,0 +1,463 @@
> [...]
> +
> +###### implementation
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.dunst ];
> +    systemd.user.services.dunst = {
> +      description = "Dunst: lightweight and customizable notification daemon";
> +      wantedBy = [ "default.target" ];

I believe `default.target` is used for user services because there is no standard `graphical.target`, unlike for system services. Havent' checked if we provide such a thing, though.
