From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [soundkonverter] init at 3.0.1
Date: Sat, 13 Apr 2019 20:46:43 +0000
Message-ID: <57793.rc275131894@nixpkgs.nixlore.dev>
In-Reply-To: <57793.patch.7218dec1320b@nixpkgs.nixlore.dev>
References: <57793@nixpkgs.nixlore.dev> <57793.patch.7218dec1320b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57793#discussion_r275131894
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundkonverter/default.nix b/pkgs/applications/audio/soundkonverter/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    sha256 = "1g2khdsjmsi4zzynkq8chd11cbdhjzmi37r9jhpal0b730nq9x7l";
> +  };
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ cmake extra-cmake-modules pkgconfig kdelibs4support makeWrapper ];
> +  propagatedBuildInputs = [ libkcddb kconfig kconfigwidgets ki18n kdelibs4support kio solid kwidgetsaddons kxmlgui qtbase phonon];
> +  buildInputs = [ taglib ] ++ runtimeDeps;
> +  # encoder plugins go to ${out}/lib so they're found by kbuildsycoca5
> +  cmakeFlags = [ ("-DCMAKE_INSTALL_PREFIX=\${out}") ];

The parenthesis are not required here, and `\${out}` could just become `$out` for more simplicity
