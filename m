From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Thu, 19 Sep 2019 21:34:19 +0000
Message-ID: <68608.rc326393389@nixpkgs.nixlore.dev>
In-Reply-To: <68608.rc326386504@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev> <68608.rc326386504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r326393389
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-initial-setup/default.nix b/pkgs/desktops/gnome-3/core/gnome-initial-setup/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  mesonFlags = [
> +    "-Dregion-page=true"
> +    "-Dcheese=disabled"
> +    "-Dsoftware-sources=disabled"
> +    "-Dibus=disabled"
> +    # Disable pages not right for NixOS
> +    # For example user accounts should be preconfigured

I would expect them to use keyfile parser fromg GLib, which should support comments.
