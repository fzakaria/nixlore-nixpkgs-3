From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Tue, 13 Aug 2019 10:07:10 +0000
Message-ID: <66540.rc313317377@nixpkgs.nixlore.dev>
In-Reply-To: <66540.rc313202902@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev> <66540.rc313202902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#discussion_r313317377
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    libuuid # Satisfies the 'mount' package requirement. Contains 'mount.pc'
> +    pcre
> +    qttools
> +    qtwebengine
> +    seadrive-daemon
> +  ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

I haven't checked but I thought [this](https://github.com/NixOS/nixpkgs/blob/7bad92935d12845f31e54f3dc5bafdca3f058ad1/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L93) would take precedence still.
