From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtutilities: init at 5.13.0
Date: Thu, 11 Jul 2019 12:55:26 +0000
Message-ID: <64570.rc302526433@nixpkgs.nixlore.dev>
In-Reply-To: <64570.patch.8fe76701fd44@nixpkgs.nixlore.dev>
References: <64570@nixpkgs.nixlore.dev> <64570.patch.8fe76701fd44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64570#discussion_r302526433
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12955,6 +12955,8 @@ in
>        withQt5 = true;
>      };
>  
> +    qtutilities = callPackage ../development/libraries/qtutilities { };

Please call the package with `libsForQt5.callPackage` as per the `QT` nixpkgs documentation.
Then remove all references to the `qt5` attribute within the expression.

> see for more detail
> https://nixos.org/nixpkgs/manual/#ssec-qt-libraries
