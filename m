From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjas2: init at 0.2.0
Date: Mon, 27 Apr 2020 12:46:23 +0000
Message-ID: <84302.rc415781416@nixpkgs.nixlore.dev>
In-Reply-To: <84302.rc415747880@nixpkgs.nixlore.dev>
References: <84302@nixpkgs.nixlore.dev> <84302.rc415747880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84302#discussion_r415781416
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ninjas2/default.nix b/pkgs/applications/audio/ninjas2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [
> +    libjack2 xorg.libX11 libGL mesa libsndfile libsamplerate
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/lv2
> +    cp -r bin/ninjas2.lv2 $out/lib/lv2

Thanks, done.
