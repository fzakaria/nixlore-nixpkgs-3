From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Wed, 27 May 2020 17:59:16 +0000
Message-ID: <88767.rc431339006@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429636138@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429636138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r431339006
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "libgnome-volume-control";
> +    rev = "ae1a34aafce7026b8c0f65a43c9192d756fe1057";
> +    sha256 = "0a4qh5pgyjki904qf7qmvqz2ksxb0p8xhgl2aixfbhixn0pw6saw";
> +  };
> +
> +  # The upstream desktop file in phosh repo points to a stub executable

Ok. Now I see how this is supposed to work: looking at the [Libre 5 base image](https://source.puri.sm/Librem5/librem5-base/-/tree/master/default) you can see they add [sm.puri.OSK0.desktop](https://source.puri.sm/Librem5/librem5-base/-/blob/master/default/sm.puri.OSK0.desktop) that executes [osk-wayland](https://source.puri.sm/Librem5/librem5-base/-/blob/master/default/osk-wayland).

So, I think we need to decide if we want to install squeekboard + the desktop file with Phosh (like the package from alpine https://git.alpinelinux.org/aports/tree/community/phosh) or let the user decide to configure this files manually in their `configuration.nix`
