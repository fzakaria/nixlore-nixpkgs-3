From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ubertooth package and module
Date: Sun, 19 Jul 2020 11:37:17 +0000
Message-ID: <87750.rc456897594@nixpkgs.nixlore.dev>
In-Reply-To: <87750.rc430266076@nixpkgs.nixlore.dev>
References: <87750@nixpkgs.nixlore.dev> <87750.rc430266076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87750#discussion_r456897594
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

Because I have no knowledge about macOS and nobody else tested it, I removed the OS-dependent stuff and marked `ubertooth` as Linux package. Of course, PRs to address this are very welcome.
