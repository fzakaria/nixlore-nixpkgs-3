From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 07:14:29 +0000
Message-ID: <48637.rc248559108@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248543709@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248543709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248559108
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/elementary.nix b/nixos/modules/services/x11/desktop-managers/elementary.nix
> @@ -0,0 +1,212 @@
> [...]
> +          Useful for GSettings-conditional autostart.
> +
> +          Note that this should be a last resort; patching the package is preferred (see GPaste).
> +        '';
> +        apply = list: list ++
> +        [
> +          pkgs.elementary.elementary-dpms-helper
> +          pkgs.elementary.elementary-settings-daemon # TODO: I shouldn't need to do this

Thanks for the information. Though my vague comment here certainly isn't much help to future me, as I actually don't know what I didn't do :smile:  

Only thing that sounds foreign to me is the point on `etc/xdg/autostart`. What does that have to do with the settings daemon? I've patched the autostarts.
