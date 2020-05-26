From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ubertooth package and module
Date: Tue, 26 May 2020 09:15:48 +0000
Message-ID: <87750.rc430270911@nixpkgs.nixlore.dev>
In-Reply-To: <87750.rc430266076@nixpkgs.nixlore.dev>
References: <87750@nixpkgs.nixlore.dev> <87750.rc430266076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87750#discussion_r430270911
X-GitHub-Login: oxzi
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

Thanks for this catch. Based on the [Build Guide](https://github.com/greatscottgadgets/ubertooth/wiki/Build-Guide) their are no additional dependencies for macOS. Thus, I would make this optional and perhaps somebody could check this? Otherwise I would mark this as a Linux-only package.
