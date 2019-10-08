From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-wlrobs: init at 20191008
Date: Tue, 08 Oct 2019 16:49:24 +0000
Message-ID: <70750.rc332620881@nixpkgs.nixlore.dev>
In-Reply-To: <70750.rc332596043@nixpkgs.nixlore.dev>
References: <70750@nixpkgs.nixlore.dev> <70750.rc332596043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70750#discussion_r332620881
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "1d2mlybkwyr0jw6paamazla2a1cyj60bs10i0lk9jclxnp780fy6";
> +  };
> +
> +  buildInputs = [ wayland obs-studio ];
> +
> +  preBuild = ''
> +    cd Release
> +  '';

I think the source isn't in `hg-archive/Release`, and just the build tooling lives in that dir. That is why I picked `cd` instead... Not sure.
