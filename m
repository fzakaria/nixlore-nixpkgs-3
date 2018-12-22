From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Sat, 22 Dec 2018 09:41:54 +0000
Message-ID: <32050.rc243731952@nixpkgs.nixlore.dev>
In-Reply-To: <32050.rc243577114@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev> <32050.rc243577114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#discussion_r243731952
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      ++ stdenv.lib.optional enableSystemd systemd
> +      ++ stdenv.lib.optional enableBidi fribidi;
> +
> +    buildFlags = [ "vdr" "i18n" ]
> +      ++ stdenv.lib.optional enableSystemd "SDNOTIFY=1"
> +      ++ stdenv.lib.optional enableBidi "BIDI=1";
> +
> +    propagatedBuildInputs = [ pkgconfig gettext ];

The problem is that it also propagate to every other package that uses vdr somehow, which can be surprising at times. You can abstract it way in a variable or so or use `vdr.propagatedBuildInputs` explicit.
