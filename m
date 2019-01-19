From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qMasterPassword: init at 1.2.2
Date: Sat, 19 Jan 2019 18:18:35 +0000
Message-ID: <53452.rc249252902@nixpkgs.nixlore.dev>
In-Reply-To: <53452.patch.c53fe37d0e7f@nixpkgs.nixlore.dev>
References: <53452@nixpkgs.nixlore.dev> <53452.patch.c53fe37d0e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53452#discussion_r249252902
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qMasterPassword/default.nix b/pkgs/applications/misc/qMasterPassword/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [ qt5.qmake ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/{applications,pixmaps,icons/qmasterpassword,doc/qMasterPassword}
> +    mv qMasterPassword $out/bin
> +    mv data/qMasterPassword.desktop $out/share/applications
> +    mv data/icons/app_icon.png $out/share/pixmaps/qmasterpassword.png

Perhaps
```suggestion
    mv data/icons/app_icon.png $out/share/icons/hicolor/512x512/apps/qmasterpassword.png
```
