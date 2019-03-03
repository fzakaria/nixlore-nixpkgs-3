From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-settings-daemon: init
Date: Sun, 03 Mar 2019 02:01:04 +0000
Message-ID: <56562.rc261848786@nixpkgs.nixlore.dev>
In-Reply-To: <56562.rc261811444@nixpkgs.nixlore.dev>
References: <56562@nixpkgs.nixlore.dev> <56562.rc261811444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56562#discussion_r261848786
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix b/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ cfg.package ];

Hmm, I do not consider that part of public interface but Nix does not really help us here. We ought to create a minimal GNOME profile. Something like https://gitlab.com/yegortimoshenko/dotfiles/blob/master/modules/services/gnome3.nix
