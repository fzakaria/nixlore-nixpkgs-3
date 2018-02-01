From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-power-manager: init at 3.26.0
Date: Thu, 01 Feb 2018 23:41:30 +0000
Message-ID: <34480.rc165522332@nixpkgs.nixlore.dev>
In-Reply-To: <34480.rc165520622@nixpkgs.nixlore.dev>
References: <34480@nixpkgs.nixlore.dev> <34480.rc165520622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34480#discussion_r165522332
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-power-manager/default.nix b/pkgs/desktops/gnome-3/apps/gnome-power-manager/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [
> +    gtk3
> +    glib
> +    upower
> +    intltool
> +    gnome3.defaultIconTheme
> +    gnome3.gsettings_desktop_schemas

The app creates it's own gsettings:  https://github.com/GNOME/gnome-power-manager/blob/9c91bf6ed47265466f06677fddb1940bebfd6e9e/src/gpm-statistics.c#L1923

What does `gnome3.gesttings_desktop_schemas` do?  Does it provides some default gsettings?
