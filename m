From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 05:55:52 +0000
Message-ID: <48637.rc248546468@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248543709@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248543709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248546468
X-GitHub-Login: jtojnar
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

You will need to add the package to

* `etc/xdg/autostart`: (I think) to [`XDG_CONFIG_DIRS`](https://specifications.freedesktop.org/autostart-spec/autostart-spec-latest.html#idm140434866702736) for the executable launched by the session desktop file; see Flashback for [an example](https://github.com/NixOS/nixpkgs/blob/869245c44822c21c1efca1ec46923f6615990342/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix#L143)
* `lib/udev/rules.d`: to `services.udev.packages`
* `share/gsettings-schemas`: to closure of packages that need those schemas
* `share/polkit-1/actions`: to `environment.systemPackages` (polkit looks to system profile when enabled)
