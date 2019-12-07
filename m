From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twinkle: init at 1.10.2
Date: Sat, 07 Dec 2019 10:38:07 +0000
Message-ID: <74767.rc355114629@nixpkgs.nixlore.dev>
In-Reply-To: <74767.rc355113588@nixpkgs.nixlore.dev>
References: <74767@nixpkgs.nixlore.dev> <74767.rc355113588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74767#discussion_r355114629
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/twinkle/default.nix b/pkgs/applications/networking/instant-messengers/twinkle/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      url = "https://github.com/LubosD/twinkle/pull/152.patch";
> +      sha256 = "39fc6cef3e88cfca8db44612b2d082fb618027b0f99509138d3c0d2777a494c2";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ cmake bison flex wrapQtAppsHook bcg729 ];
> +
> +  cmakeFlags = [ "-DWITH_G729=On" "-DWITH_SPEEX=On" "-DWITH_ILBC=On" /* "-DWITH_DIAMONDCARD=On" broken code */ ];

Seems ancient and broken

```
/build/source/src/gui/mphoneform.cpp: In member function 'void MphoneForm::init()':
/build/source/src/gui/mphoneform.cpp:244:9: error: 'class QMenu' has no member named 'insertItem'; did you mean 'insertMenu'?
   menu->insertItem("Diamondcard", Diamondcard);
         ^~~~~~~~~~
         insertMenu
```
