From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd-mpris: init at 0.2.3
Date: Sat, 27 Jul 2019 20:07:06 +0000
Message-ID: <65340.rc307976421@nixpkgs.nixlore.dev>
In-Reply-To: <65340.rc307976039@nixpkgs.nixlore.dev>
References: <65340@nixpkgs.nixlore.dev> <65340.rc307976039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65340#discussion_r307976421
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

@Infinisil could you explain why I'm not able to enable the systemd service with `systemctl enable` when the package is installed to my user environment? I've wrote about it in [my first comment](https://github.com/NixOS/nixpkgs/pull/65340#issue-300804704).
