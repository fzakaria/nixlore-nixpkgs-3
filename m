From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Define XCURSOR_PATH environment variable.
Date: Sat, 18 Mar 2017 17:49:43 +0000
Message-ID: <24005.rc106786695@nixpkgs.nixlore.dev>
In-Reply-To: <24005.patch.f80eeb5d854c@nixpkgs.nixlore.dev>
References: <24005@nixpkgs.nixlore.dev> <24005.patch.f80eeb5d854c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24005#discussion_r106786695
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -20,6 +20,7 @@ in
>        { NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
>          PAGER = mkDefault "less -R";
>          EDITOR = mkDefault "nano";
> +        XCURSOR_PATH = "$HOME/.icons";

This seems a little out of place at the very top level. Many of us don't even use a graphical system. All my NixOS boxes are headless EC2 instances. This doesn't really hurt anything, but it probably belongs in a different module?
