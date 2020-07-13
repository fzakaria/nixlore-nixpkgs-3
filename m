From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 13 Jul 2020 14:20:02 +0000
Message-ID: <83021.rc453684615@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r453684615
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    mkdir -p $out/share/pixmaps
> +    cp share/applications/$pname.desktop $out/share/applications/$pname.desktop
> +    cp share/$pname/icons/${pname}_256x256.png $out/share/pixmaps/$pname.png
> +  '';
> +
> +  postFixup = ''
> +    patchShebangs bin/gcstar
> +    patchShebangs ./install

Why is this needed? By this time, the installation script already ran.
