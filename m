From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sndio init and add support
Date: Tue, 16 Apr 2019 11:54:46 +0000
Message-ID: <59652.rc275758969@nixpkgs.nixlore.dev>
In-Reply-To: <59652.patch.0157954e9b30@nixpkgs.nixlore.dev>
References: <59652@nixpkgs.nixlore.dev> <59652.patch.0157954e9b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59652#discussion_r275758969
X-GitHub-Login: symphorien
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

```suggestion
    "DESTDIR=${placeholder "out"}"
```
This is probably less hacky.
