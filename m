From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adapta-gtk-theme: 3.94.0.149 -> 3.95.0.1
Date: Mon, 01 Oct 2018 19:21:37 +0000
Message-ID: <47619.rc221726111@nixpkgs.nixlore.dev>
In-Reply-To: <47619.patch.431688a55ad6@nixpkgs.nixlore.dev>
References: <47619@nixpkgs.nixlore.dev> <47619.patch.431688a55ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47619#discussion_r221726111
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
> @@ -34,9 +34,10 @@ stdenv.mkDerivation rec {
> [...]
>    configureFlags = [
> -    "--disable-gtk_legacy"
> -    "--disable-gtk_next"
> -    "--disable-unity"
> +    "--disable-gtk_next" # GTK 4.0
> +    "--enable-gnome"
> +    "--enable-parallel"
> +    "--enable-plank"

Would it make sense to add settings to en/disable those? And why are we not using the latest gtk?
