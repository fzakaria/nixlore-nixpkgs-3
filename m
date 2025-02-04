From: "Nobody-alias-N" <Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Tue, 04 Feb 2025 00:26:38 +0000
Message-ID: <363124.rc1940309446@nixpkgs.nixlore.dev>
In-Reply-To: <363124.patch.c4bd2b347334@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev> <363124.patch.c4bd2b347334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#discussion_r1940309446
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250204002638.JVuf5I1pT-jWNbSTi8DB1EyIUEPnQy1ZG3z1IvT5z9A@z>

> diff --git a/pkgs/by-name/qq/qqsp/package.nix b/pkgs/by-name/qq/qqsp/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [
> +    qt5.qmake
> +    qt5.qtbase
> +    qt5.qtmultimedia
> +    qt5.qtwebengine
> +    qt5.wrapQtAppsHook
> +    librsvg
> +  ];

Suppress the new GCC 14 error
(the reason why you can not see the error is because your branch is old)
```suggestion
  ];
  env.NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
```
