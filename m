From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd-mpris: init at 0.2.3
Date: Sat, 27 Jul 2019 21:29:30 +0000
Message-ID: <65340.rc307978123@nixpkgs.nixlore.dev>
In-Reply-To: <65340.rc307976039@nixpkgs.nixlore.dev>
References: <65340@nixpkgs.nixlore.dev> <65340.rc307976039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65340#discussion_r307978123
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpd-mpris/default.nix b/pkgs/tools/audio/mpd-mpris/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  subPackages = [ "cmd/${pname}" ];
> +
> +  postInstall = ''
> +    substituteInPlace mpd-mpris.service \
> +      --replace /usr/bin $out/bin
> +    mkdir -p $out/lib/systemd/user
> +    cp mpd-mpris.service $out/lib/systemd/user

Ah, it's a user service, missed that. I don't think I've ever seen those being used as you described with nix-env, so maybe nobody ever thought of making that work.

It also doesn't seem like [home-manager](https://github.com/rycee/home-manager) supports running service files from packages, but that's definitely a place where you could add support for that without much trouble.
