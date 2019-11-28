From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qjoypad: 4.1.0 -> 4.3.0
Date: Thu, 28 Nov 2019 04:14:19 +0000
Message-ID: <74330.rc351586419@nixpkgs.nixlore.dev>
In-Reply-To: <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev> <74330.patch.f0d25fee1158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330#discussion_r351586419
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
> @@ -1,19 +1,18 @@
> [...]
> +    repo = "qjoypad";
> +    rev = "v${version}";
> +    sha256 = "0ps85ncqmy8jz3zzyv5f5z4564kkgcl799ri4kcz407mjyc4fvs6";
>    };
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ libX11 libXtst qt4 ];
> +  nativeBuildInputs = [ pkgconfig cmake ];
> +  buildInputs = [ libX11 libXtst qt5.qtbase qt5.qttools qt5.qtx11extras ];

```suggestion
  buildInputs = [ libX11 libXtst qtbase qttools qtx11extras ];
```
