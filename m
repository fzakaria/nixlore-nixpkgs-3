From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-to-panel: init at v11
Date: Fri, 29 Dec 2017 18:40:21 +0000
Message-ID: <33177.rc159091453@nixpkgs.nixlore.dev>
In-Reply-To: <33177.patch.19175d4f7b4c@nixpkgs.nixlore.dev>
References: <33177@nixpkgs.nixlore.dev> <33177.patch.19175d4f7b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33177#discussion_r159091453
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/dash-to-panel/default.nix b/pkgs/desktops/gnome-3/extensions/dash-to-panel/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jderose9";
> +    repo = "dash-to-panel";
> +    rev = version;
> +    sha256 = "1bfcnrhw6w8yrz8sw520kwwshmplkg4awpvz07kg4d73m6zn4mw2";
> +  };
> +
> +  nativeBuildInputs = [

This should likely not be `nativeBuildInputs` but `buildInputs`.

This is related to cross compilation of nixpkgs.

`nativeBuildInputs` are for dependencies needed during the build process (think compilers, build tools etc) and `buildInputs` are for things that end up getting used on the target platform (think shared libraries and such needed at runtime).
