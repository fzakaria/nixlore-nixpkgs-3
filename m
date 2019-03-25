From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Mon, 25 Mar 2019 08:50:49 +0000
Message-ID: <57033.rc268534788@nixpkgs.nixlore.dev>
In-Reply-To: <57033.patch.f6da38a42b66@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.patch.f6da38a42b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r268534788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    install -Dm 644 mkchromecast.desktop $out/share/applications/mkchromecast.desktop
> +    install -Dm 644 -t $out/lib/mkchromecast mkchromecast/*.py
> +    install -Dm 644 -t $out/lib/mkchromecast/getch mkchromecast/getch/*.py
> +    install -Dm 644 nodejs/html5-video-streamer.js $out/lib/nodejs/html5-video-streamer.js
> +    install -Dm 644 -t $out/share/images/ images/google*.png
> +    install -Dm 644 images/mkchromecast.xpm $out/share/pixmaps/mkchromecast.xpm
> +    install -Dm 755 mkchromecast.py $out/bin/mkchromecast
> +    wrapProgram "$out/bin/mkchromecast"

Does this line actually do anything?
