From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and enable Bolt to support Thunderbolt 3 settings in GNOME
Date: Tue, 19 Feb 2019 13:32:23 +0000
Message-ID: <56046.rc258038528@nixpkgs.nixlore.dev>
In-Reply-To: <56046.rc258022439@nixpkgs.nixlore.dev>
References: <56046@nixpkgs.nixlore.dev> <56046.rc258022439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56046#discussion_r258038528
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bolt/default.nix b/pkgs/os-specific/linux/bolt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
> +  PKG_CONFIG_UDEV_UDEVDIR = "${placeholder "out"}/lib/udev";
> +
> +  meta = with stdenv.lib; {
> +    description = "Thunderbolt 3 device management daemon";
> +    homepage = https://gitlab.freedesktop.org/bolt/bolt;
> +    repositories.git = https://gitlab.freedesktop.org/bolt/bolt.git;

Will remove.

I can't for the life of me figure out where I even found out about that attribute -- the manuals seem to be up to date. Must've been from stumbling across an old blog post or something.
