From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] welle-io: init at 1.0-rc1
Date: Thu, 21 Dec 2017 01:32:15 +0000
Message-ID: <32865.rc158178554@nixpkgs.nixlore.dev>
In-Reply-To: <32865.patch.b0a57e31a588@nixpkgs.nixlore.dev>
References: <32865@nixpkgs.nixlore.dev> <32865.patch.b0a57e31a588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32865#discussion_r158178554
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/welle-io/default.nix b/pkgs/applications/misc/welle-io/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    qtmultimedia
> +    qtquickcontrols
> +    qtquickcontrols2
> +    rtl-sdr
> +  ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +

I'd appreciate if attributes were in the familiar order: nativeBuildInputs, buildInputs, cmakeFlags, enableParallelBuilding (which is now the default for cmake, qmake and meson projects).
