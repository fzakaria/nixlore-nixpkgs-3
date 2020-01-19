From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasher: init at 2018-04-03
Date: Sun, 19 Jan 2020 23:23:17 +0000
Message-ID: <78051.rc368332036@nixpkgs.nixlore.dev>
In-Reply-To: <78051.patch.2513c143329f@nixpkgs.nixlore.dev>
References: <78051@nixpkgs.nixlore.dev> <78051.patch.2513c143329f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78051#discussion_r368332036
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/dasher/default.nix b/pkgs/applications/accessibility/dasher/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  configureFlags = lib.optional (!speechSupport) "--disable-speech";
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    wrapGAppsHook
> +    pkgconfig
> +    gnome3.gnome-common
> +    glib

why are things like `glib` and `gtk3` native?
