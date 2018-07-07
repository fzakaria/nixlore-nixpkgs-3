From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Sat, 07 Jul 2018 12:48:14 +0000
Message-ID: <43133.rc200811560@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r200811560
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgsignon-glib/default.nix b/pkgs/development/libraries/libgsignon-glib/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
> +
> +  configureFlags = [
> +    "--enable-introspection=yes"
> +    "--disable-static"
> +    "--enable-gtk-doc"
> +    "--enable-dbus-type=session"
> +    "--enable-python"

We might want to move python to a separate output: https://github.com/NixOS/nixpkgs/commit/84fc0622cf4bfa1660b83b0b65f02cd9e7a460d4
