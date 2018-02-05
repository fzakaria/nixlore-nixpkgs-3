From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add presentation app Spice Up
Date: Mon, 05 Feb 2018 06:35:28 +0000
Message-ID: <34546.rc165890581@nixpkgs.nixlore.dev>
In-Reply-To: <34546.patch.8a7fd9d41f06@nixpkgs.nixlore.dev>
References: <34546@nixpkgs.nixlore.dev> <34546.patch.8a7fd9d41f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34546#discussion_r165890581
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/spice-up/default.nix b/pkgs/applications/office/spice-up/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +  patches = [ ./0001-Remove-environment-dependant-CMake-configuration.patch ];
> +
> +  XDG_DATA_DIRS = [ "${granite}/share" "${gnome3.libgee}/share" ];
> +
> +  # Add extra packages to the VAPI path
> +  # There is no environment variable, so we must edit the CMakeLists.txt
> +  postPatch = ''

No longer necessary?
