From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Theming options for Gtk and Qt
Date: Mon, 14 Oct 2019 17:29:45 +0000
Message-ID: <71079.rc334586887@nixpkgs.nixlore.dev>
In-Reply-To: <71079.rc334276429@nixpkgs.nixlore.dev>
References: <71079@nixpkgs.nixlore.dev> <71079.rc334276429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71079#discussion_r334586887
X-GitHub-Login: ghost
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

@jtojnar Renamed. If you're about implementation, it was borrowed from @rycee https://github.com/rycee/home-manager/blob/master/modules/misc/gtk.nix `home-manager` gtk module and works fine for people
