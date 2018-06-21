From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 23:15:42 +0000
Message-ID: <42325.rc197303627@nixpkgs.nixlore.dev>
In-Reply-To: <42325.rc197260950@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.rc197260950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197303627
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amtk/default.nix b/pkgs/development/libraries/amtk/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkgconfig
> +  ];
> +
> +  buildInputs = [
> +    dbus.daemon
> +    gnome3.gtk.dev

I think we usually do not use `dev` outputs, since this will probably also use a library that will be in a different output (`out`). It works because the builder somehow inserts other outputs as well or something.
