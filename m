From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] dunst service: init [wip, stalled]
Date: Mon, 03 Oct 2016 08:21:23 +0000
Message-ID: <19183.rc81507845@nixpkgs.nixlore.dev>
In-Reply-To: <19183.patch.4ec2309bc762@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev> <19183.patch.4ec2309bc762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183#discussion_r81507845
X-GitHub-Login: groxxda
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

`graphical.target` seems like a better fit to me
