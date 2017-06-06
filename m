From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: init at 1.5.8
Date: Tue, 06 Jun 2017 12:47:25 +0000
Message-ID: <26349.rc120348171@nixpkgs.nixlore.dev>
In-Reply-To: <26349.patch.54b23e605c33@nixpkgs.nixlore.dev>
References: <26349@nixpkgs.nixlore.dev> <26349.patch.54b23e605c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26349#discussion_r120348171
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tilix/default.nix b/pkgs/applications/misc/tilix/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +
> +  ldLibraryPath = stdenv.lib.makeLibraryPath (gtkd.ldLibraries ++ [ libsecret ]);
> +  preFixup = ''
> +    substituteInPlace $out/share/applications/com.gexperts.Tilix.desktop \
> +      --replace "Exec=tilix" "Exec=$out/bin/tilix"
> +
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${ldLibraryPath}")

Why set `LD_LIBRARY_PATH`? What is it that cannot find the libraries?
