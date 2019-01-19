From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Sat, 19 Jan 2019 22:17:33 +0000
Message-ID: <48637.rc249259205@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r249259205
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

I had to add this because `switchboard-plug-datetime` would crash with
```
Settings schema 'org.gnome.Evolution.DefaultSources' is not installed
```
when selected.

Didn't find a direct reference to that key in the source though.
