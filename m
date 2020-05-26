From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ubertooth package and module
Date: Tue, 26 May 2020 09:21:16 +0000
Message-ID: <87750.rc430274175@nixpkgs.nixlore.dev>
In-Reply-To: <87750.rc430266076@nixpkgs.nixlore.dev>
References: <87750@nixpkgs.nixlore.dev> <87750.rc430266076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87750#discussion_r430274175
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/ubertooth/default.nix b/pkgs/applications/radio/ubertooth/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = version;
> +    sha256 = "1da5fsjwc5szclq6h5wznvgwikd1qqv8gbmv38h0fpc12lwn85c4";
> +  };
> +
> +  sourceRoot = "source/host";
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ bluez libbtbb libpcap libusb1 ];

It might need some framework like `CoreBluetooth` or so: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/modules/qtwebengine.nix#L187
