From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Mon, 20 Apr 2020 21:36:57 +0000
Message-ID: <84117.rc411709172@nixpkgs.nixlore.dev>
In-Reply-To: <84117.r396824378@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.r396824378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r411709172
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  nativeBuildInputs = [ cmake libressl wrapQtAppsHook ];
> +  cmakeFlags = "-DCMAKE_BUILD_TYPE=Release";
> +  buildInputs = [ SDL2 qtbase python2 ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://yuzu-emu.org";
> +    description = "An experimental open-source emulator for the Nintendo Switch";
> +    license = licenses.gpl2;

At the tail end of the license file there's some additional licenses listed for various assets included with yuzu. Unfortunately some of these assets are under CC BY-ND 3.0, which is a non-free license.

`license = with licenses; [ gpl2 cc-by-nd-30 cc0  ];`
