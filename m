From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Mon, 25 Mar 2019 00:50:40 +0000
Message-ID: <57033.rc268463837@nixpkgs.nixlore.dev>
In-Reply-To: <57033.rc266978670@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.rc266978670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r268463837
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    install -Dm 644 -t $out/lib/mkchromecast mkchromecast/*.py
> +    install -Dm 644 -t $out/lib/mkchromecast/getch mkchromecast/getch/*.py
> +    install -Dm 644 nodejs/html5-video-streamer.js $out/lib/nodejs/html5-video-streamer.js
> +    install -Dm 644 -t $out/share/images/ images/google*.png
> +    install -Dm 644 images/mkchromecast.xpm $out/share/pixmaps/mkchromecast.xpm
> +    install -Dm 755 mkchromecast.py $out/bin/mkchromecast
> +    wrapProgram "$out/bin/mkchromecast" \
> +      --prefix PYTHONPATH : "$out/lib:$out/lib/mkchromecast/getch:$PYTHONPATH" \

I'm not sure why entirely, in the context of Nixpkgs – is there a better way? I have just tested without the getch line and it works fine; it was there because of some issues with it that might have been specific to some interactive testing I was doing in `nix-shell` but it seems to work fine with `nix-build -A` and `nix-env -i`. I have removed it now.
