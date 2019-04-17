From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtranslator: init at 3.32.0
Date: Wed, 17 Apr 2019 00:00:42 +0000
Message-ID: <59746.rc276036246@nixpkgs.nixlore.dev>
In-Reply-To: <59746.rc276033140@nixpkgs.nixlore.dev>
References: <59746@nixpkgs.nixlore.dev> <59746.rc276033140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59746#discussion_r276036246
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gtranslator/default.nix b/pkgs/tools/text/gtranslator/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  buildInputs = [
> +    libxml2
> +    glib
> +    gtk3
> +    gtksourceview4
> +    libgda
> +    gspell
> +    gnome3.gsettings-desktop-schemas

Ahh
```
inherit (gnome3) gsettings-desktop-schemas;
```

Could we move that out?
