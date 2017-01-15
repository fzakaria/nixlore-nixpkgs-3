From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sun, 15 Jan 2017 16:12:08 +0000
Message-ID: <9250.rc96141034@nixpkgs.nixlore.dev>
In-Reply-To: <9250.patch.324ec9f48db1@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev> <9250.patch.324ec9f48db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#discussion_r96141034
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -21,6 +21,8 @@ in
>          NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
>          PAGER = mkDefault "less -R";
>          EDITOR = mkDefault "nano";
> +        XDG_CONFIG_HOME = "$HOME/.config";
> +        XDG_DATA_HOME = "$HOME/.local/share";

AFAIK, there's some broken software that won't work correctly without explicitly setting them. I don't remember exactly which applications, but I set them explicitly in my config.
