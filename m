From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sndio init and add support
Date: Tue, 16 Apr 2019 12:45:08 +0000
Message-ID: <59652.rc275777008@nixpkgs.nixlore.dev>
In-Reply-To: <59652.rc275758969@nixpkgs.nixlore.dev>
References: <59652@nixpkgs.nixlore.dev> <59652.rc275758969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59652#discussion_r275777008
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseaudio-module-sndio/default.nix b/pkgs/applications/audio/pulseaudio-module-sndio/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256:1xngzqhg01df9fgadv10nmjxpzsykycbxrs241ilpr98x1vf1kn5";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ sndio pulseaudio libtool ];
> +  makeFlags = [
> +    "DESTDIR=$$out"

Done. There's a few places in nixpkgs which do it exactly like I did, but the majority follows your suggestion. Maybe those should be refactored.
