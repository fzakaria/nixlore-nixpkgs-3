From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmusfm: init at 2018-10-11
Date: Tue, 30 Oct 2018 16:46:51 +0000
Message-ID: <49467.rc229389484@nixpkgs.nixlore.dev>
In-Reply-To: <49467.patch.c8c77476dc32@nixpkgs.nixlore.dev>
References: <49467@nixpkgs.nixlore.dev> <49467.patch.c8c77476dc32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49467#discussion_r229389484
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cmusfm/default.nix b/pkgs/applications/audio/cmusfm/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "cmusfm";
> +    rev = "${version}";
> +    sha256 = "0wpwdwgyrp64nvwc6shy0n387p31j6aw6cnmfi9x2y1jhl5hbv6b";
> +  };
> +  # building
> +  configureFlags = "--enable-libnotify";
> +  autoreconfPhase = "autoreconf --install";
> +  nativeBuildInputs = [ autoreconfHook pkgconfig curl libnotify gdk_pixbuf ];

The program executed during build should go to `nativeBuildInputs`, the libraries used at run-time should go to `buildInputs`.
