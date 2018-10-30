From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Tue, 30 Oct 2018 20:15:28 +0000
Message-ID: <47059.rc229468886@nixpkgs.nixlore.dev>
In-Reply-To: <47059.patch.3a16083fe077@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev> <47059.patch.3a16083fe077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#discussion_r229468886
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/nautilus-python/default.nix b/pkgs/desktops/gnome-3/misc/nautilus-python/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # checking for python platform... linux
> +  # checking for python script directory... ${prefix}/lib/python3.6/site-packages
> +  # checking for python extension module directory... ${exec_prefix}/lib/python3.6/site-packages
> +  # checking for headers required to compile python extensions... found
> +  # checking for libraries required to embed python... no
> +  # configure: error: could not find Python lib
> +  configurePhase = ''
> +    NOCONFIGURE=1 ./autogen.sh

This should generally go to `preConfigure`, though it is not needed with the dist tarball.
