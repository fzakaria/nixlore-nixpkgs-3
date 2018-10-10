From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Wed, 10 Oct 2018 10:24:04 +0000
Message-ID: <47631.rc224019822@nixpkgs.nixlore.dev>
In-Reply-To: <47631.rc223928679@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev> <47631.rc223928679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#discussion_r224019822
X-GitHub-Login: makefu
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

i just checked, com.github.geigi.cozy is inside the .desktop file, i still think symlinking it to something you can actually find in your path is a good idea.
