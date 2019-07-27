From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd-mpris: init at 0.2.3
Date: Sat, 27 Jul 2019 19:57:47 +0000
Message-ID: <65340.rc307976178@nixpkgs.nixlore.dev>
In-Reply-To: <65340.rc307976026@nixpkgs.nixlore.dev>
References: <65340@nixpkgs.nixlore.dev> <65340.rc307976026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65340#discussion_r307976178
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpd-mpris/default.nix b/pkgs/tools/audio/mpd-mpris/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "An implementation of the MPRIS protocol for MPD";
> +    homepage = "https://github.com/natsukagami/mpd-mpris";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ doronbehar ];
> +    platforms = platforms.all;

Maybe this should be set to `platforms.linux` as for as FAIK mpris is a Linux only protocol?
