From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 238 -> 239
Date: Sun, 05 Aug 2018 17:04:32 +0000
Message-ID: <44451.rc207742565@nixpkgs.nixlore.dev>
In-Reply-To: <44451.rc207741318@nixpkgs.nixlore.dev>
References: <44451@nixpkgs.nixlore.dev> <44451.rc207741318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44451#discussion_r207742565
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -145,16 +145,6 @@ in stdenv.mkDerivation rec {
> [...]
> -    # https://github.com/systemd/systemd/pull/8580
> -    (fetchpatch {
> -      url = https://github.com/systemd/systemd/pull/8580.patch;
> -      sha256 = "1yp07hlpgqq0h2y0qc3kasswzkycz6p8d56d695ck1qa2f5bdfgn";
> -    })
> -  ];
> -
> -  hardeningDisable = [ "stackprotector" ];

Most probably it didn't build at the time, if I recall correctly it was systemd-boot that failed. I'm quite sure it was at build time but nonetheless it might be good to try the bootloader test. I'll give it a shot.
