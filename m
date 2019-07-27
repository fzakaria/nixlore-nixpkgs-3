From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd-mpris: init at 0.2.3
Date: Sat, 27 Jul 2019 21:45:23 +0000
Message-ID: <65340.rc307978441@nixpkgs.nixlore.dev>
In-Reply-To: <65340.rc307976039@nixpkgs.nixlore.dev>
References: <65340@nixpkgs.nixlore.dev> <65340.rc307976039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65340#discussion_r307978441
X-GitHub-Login: doronbehar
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

So you are saying in general that systemd's user services search path just doesn't include `~/.nix-profile/lib/systemd/user/`? That's rather unfortunate.. In any case, I guess it would be find to leave it as ease, unless you wish to add a user module service like `services.keybase` for example..
