From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Fri, 20 Sep 2019 03:22:03 +0000
Message-ID: <68608.rc326458333@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r326458333
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gnome-initial-setup.nix b/nixos/modules/services/desktops/gnome3/gnome-initial-setup.nix
> @@ -4,6 +4,44 @@
> [...]
> +
> +  # GNOME initial setup's run is conditioned on whether
> +  # the gnome-initial-setup-done file exists in XDG_CONFIG_HOME
> +  # Because of this, every existing user will have initial setup
> +  # running because they never ran it before.
> +  #
> +  # To prevent this we create the file if the users stateVersion
> +  # is older than 20.03 (the release we added this module).

Indeed this is terrifying :smile: 

No idea why this wasn't rewritten to use gsettings, Pantheon's onboarding application keeps a key of pages viewed to condition it starting. With something like that this could become a simple gsettings override.
