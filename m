From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pommed service: Replace broken pommed package with pommed-light
Date: Sun, 01 Jan 2017 12:25:14 +0000
Message-ID: <21267.rc94283307@nixpkgs.nixlore.dev>
In-Reply-To: <21267.patch.8ffa6c5a96a3@nixpkgs.nixlore.dev>
References: <21267@nixpkgs.nixlore.dev> <21267.patch.8ffa6c5a96a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21267#discussion_r94283307
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pommed-light/default.nix b/pkgs/os-specific/linux/pommed-light/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    install -Dm644 pommed.1 $out/share/man/man1/pommed.1
> +
> +    # Sounds
> +    install -Dm644 pommed/data/goutte.wav $out/share/pommed/goutte.wav
> +    install -Dm644 pommed/data/click.wav $out/share/pommed/click.wav
> +  '';
> +
> +  meta = {

Perhaps add `meta.platforms = stdenv.lib.platforms.linux`.

Also, have you considered adding yourself as the maintainer?
