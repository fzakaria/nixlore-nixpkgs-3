From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twinkle: init at 1.10.2
Date: Sat, 07 Dec 2019 10:47:51 +0000
Message-ID: <74767.rc355115060@nixpkgs.nixlore.dev>
In-Reply-To: <74767.patch.367058a1ed73@nixpkgs.nixlore.dev>
References: <74767@nixpkgs.nixlore.dev> <74767.patch.367058a1ed73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74767#discussion_r355115060
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/twinkle/default.nix b/pkgs/applications/networking/instant-messengers/twinkle/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    file # libmagic
> +    libsndfile
> +    readline
> +    ucommon
> +    ccrtp
> +    qt5.qtbase
> +    qt5.qttools
> +    qt5.qtquickcontrols2

Please don't reference the `qt5` packageset per the qt packaging documentation 
* https://nixos.org/nixpkgs/manual/#sec-language-qt

and instead use `qtbase` attributes etc. formally
