From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Theming options for Gtk and Qt
Date: Sun, 13 Oct 2019 12:37:41 +0000
Message-ID: <71079.rc334276429@nixpkgs.nixlore.dev>
In-Reply-To: <71079.patch.193e2ed86ea1@nixpkgs.nixlore.dev>
References: <71079@nixpkgs.nixlore.dev> <71079.patch.193e2ed86ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71079#discussion_r334276429
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk.nix b/nixos/modules/config/gtk/gtk.nix
> @@ -0,0 +1,146 @@
> [...]
> +    let
> +      value' =
> +        if isBool value then (if value then "true" else "false")
> +        else if isString value then "\"${value}\""
> +        else toString value;
> +    in
> +      "${key} = ${value'}";
> +  toGtk3Ini = generators.toINI {

GTK3 uses GKeyFile, not ini: https://gitlab.gnome.org/GNOME/gtk/blob/3.24.12/gtk/gtksettings.c#L75-86
