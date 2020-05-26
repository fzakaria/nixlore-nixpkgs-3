From: "x42" <x42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Tue, 26 May 2020 18:57:12 +0000
Message-ID: <88950.rc430637075@nixpkgs.nixlore.dev>
In-Reply-To: <88950@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r430637075
X-GitHub-Login: x42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/ardour5.nix b/pkgs/applications/audio/ardour/ardour5.nix
> @@ -0,0 +1,163 @@
> [...]
> +    patchShebangs ./tools/
> +  '';
> +
> +  postInstall = ''
> +    # wscript does not install these for some reason
> +    install -vDm 644 "build/gtk2_ardour/ardour.xml" \
> +      -t "$out/share/mime/packages"
> +    install -vDm 644 "build/gtk2_ardour/ardour5.desktop" \

ardour6.desktop
