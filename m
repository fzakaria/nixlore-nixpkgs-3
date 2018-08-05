From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 238 -> 239
Date: Sun, 05 Aug 2018 20:34:36 +0000
Message-ID: <44451.rc207747692@nixpkgs.nixlore.dev>
In-Reply-To: <44451.rc207741318@nixpkgs.nixlore.dev>
References: <44451@nixpkgs.nixlore.dev> <44451.rc207741318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44451#discussion_r207747692
X-GitHub-Login: Mic92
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

I run nixos/tests/boot.nix earlier and also use systemd-boot on my own system.
