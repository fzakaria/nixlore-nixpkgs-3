From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motion: init at 4.0.1
Date: Mon, 07 Nov 2016 05:48:34 +0000
Message-ID: <20229.rc86716173@nixpkgs.nixlore.dev>
In-Reply-To: <20229.patch.c950840544f0@nixpkgs.nixlore.dev>
References: <20229@nixpkgs.nixlore.dev> <20229.patch.c950840544f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20229#discussion_r86716173
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/motion/default.nix b/pkgs/applications/video/motion/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +  version = "4.0.1";
> +  src = fetchFromGitHub {
> +    owner = "Motion-Project";
> +    repo = "motion";
> +    rev = "release-${version}";
> +    sha256 = "172bn2ny5r9fcb4kn9bjq3znpgl8ai84w4b99vhk5jggp2haa3bb";
> +  };
> +  buildInputs = [ autoreconfHook pkgconfig libjpeg ffmpeg ];

`autoreconfHook` and `pkgconfig` should be in `nativeBuildInputs`.
