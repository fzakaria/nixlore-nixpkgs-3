From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 238 -> 239
Date: Sun, 05 Aug 2018 16:13:33 +0000
Message-ID: <44451.rc207741318@nixpkgs.nixlore.dev>
In-Reply-To: <44451.patch.149c484ef352@nixpkgs.nixlore.dev>
References: <44451@nixpkgs.nixlore.dev> <44451.patch.149c484ef352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44451#discussion_r207741318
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

@fpletz can you recall, why this was disabled? It seems to compile for me, but I am not sure, if it has any effects at runtime.
