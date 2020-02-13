From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix launch
Date: Thu, 13 Feb 2020 23:18:03 +0000
Message-ID: <80005.rc379172974@nixpkgs.nixlore.dev>
In-Reply-To: <80005.rc379062218@nixpkgs.nixlore.dev>
References: <80005@nixpkgs.nixlore.dev> <80005.rc379062218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80005#discussion_r379172974
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -101,11 +102,10 @@ in mkDerivation {
> [...]
>    qtWrapperArgs = [
>      ''--prefix PATH : ${makeBinPath [ coreutils glib.dev pciutils procps qttools.dev utillinux ]}''
> -    ''--prefix LD_PRELOAD : ${libv4l}/lib/libv4l/v4l2convert.so''
>      # --run "cd ${placeholder "out"}/share/zoom-us"
>      # ^^ unfortunately, breaks run arg into multiple array elements, due to
>      # some bad array propagation. We'll do that in bash below
> -  ];
> +  ] ++ stdenv.lib.optional enableV4l ''--prefix LD_PRELOAD : ${libv4l}/lib/libv4l/v4l2convert.so'';

Though https://github.com/NixOS/nixpkgs/pull/80070 will be needed for this to work.
