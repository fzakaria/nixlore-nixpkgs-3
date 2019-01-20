From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Sun, 20 Jan 2019 07:38:13 +0000
Message-ID: <48637.rc249267843@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc249259205@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc249259205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r249267843
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/elementary.nix b/nixos/modules/services/x11/desktop-managers/elementary.nix
> @@ -0,0 +1,201 @@
> [...]
> +          Note that this should be a last resort; patching the package is preferred (see GPaste).
> +        '';
> +        apply = list: list ++
> +        [
> +          pkgs.elementary.elementary-dpms-helper
> +          pkgs.elementary.elementary-settings-daemon # TODO: I shouldn't need to do this
> +          pkgs.elementary.pantheon-agent-geoclue2
> +          pkgs.gnome3.evolution-data-server

I've kept `pantheon-agent-geoclue2` in session path because it truly was a last resort as no amount of patching would produce a functional agent. Same for dpms-helper I think.
