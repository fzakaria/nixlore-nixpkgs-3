From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypiWirelessFirmware: 2018-05-30 -> 2018-08-20
Date: Fri, 02 Nov 2018 02:55:42 +0000
Message-ID: <49628.rc230258169@nixpkgs.nixlore.dev>
In-Reply-To: <49628.patch.62429fe41b3a@nixpkgs.nixlore.dev>
References: <49628@nixpkgs.nixlore.dev> <49628.patch.62429fe41b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49628#discussion_r230258169
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix
> @@ -1,52 +1,49 @@
> [...]
> -
> -  # Unpack the debian package
> -  nativeBuildInputs = [ dpkg ];
> -  unpackCmd = ''
> -    if ! [[ "$curSrc" =~ \.deb$ ]]; then return 1; fi
> -    dpkg -x "$curSrc" .
> -  '';
> +  phases = [ "unpackPhase" "installPhase" ];

Please prefer to disable individual phases with the dont-style options you removed above. This way new phases that we may add won't be disabled by default.
