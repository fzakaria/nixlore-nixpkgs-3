From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 18:48:42 +0000
Message-ID: <72860.rc343265343@nixpkgs.nixlore.dev>
In-Reply-To: <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r343265343
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/gnome-photos.nix b/nixos/tests/installed-tests/gnome-photos.nix
> @@ -0,0 +1,35 @@
> [...]
> +  tested = pkgs.gnome-photos;
> +
> +  withX11 = true;
> +
> +  testConfig = {
> +    programs.dconf.enable = true;
> +    services.gnome3.at-spi2-core.enable = true; # needed for dogtail
> +    # gsettings tool with access to gsettings-desktop-schemas

Move the comment one line down.
