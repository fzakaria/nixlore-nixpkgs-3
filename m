From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Wed, 10 Oct 2018 03:40:51 +0000
Message-ID: <47631.rc223928679@nixpkgs.nixlore.dev>
In-Reply-To: <47631.patch.f20899dd41f8@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev> <47631.patch.f20899dd41f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#discussion_r223928679
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cozy-audiobooks/default.nix b/pkgs/applications/audio/cozy-audiobooks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    chmod +x data/meson_post_install.py
> +    patchShebangs data/meson_post_install.py
> +    substituteInPlace cozy/magic/magic.py --replace "ctypes.util.find_library('magic')" "'${file}/lib/libmagic${stdenv.hostPlatform.extensions.sharedLibrary}'"
> +  '';
> +  postInstall = ''
> +      wrapProgram $out/bin/com.github.geigi.cozy \
> +      --prefix PYTHONPATH : "$PYTHONPATH:$(toPythonPath $out)"
> +      ln -s $out/bin/com.github.geigi.cozy $out/bin/cozy-audiobooks

The author intended for the executable to be rddn'd and I think this won't match the `Exec` in the .desktop file either.
