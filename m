From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Fri, 24 Jan 2020 20:56:25 +0000
Message-ID: <75210.rc370838349@nixpkgs.nixlore.dev>
In-Reply-To: <75210.patch.b00cb91c9886@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.patch.b00cb91c9886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r370838349
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21416,6 +21416,12 @@ in
>    '';
>    tdesktop = qt5.callPackage ../applications/networking/instant-messengers/telegram/tdesktop { };
>  
> +  kotatogram-desktop = qt5.callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop { };
> +
> +  libtgvoip = callPackage ../development/libraries/libtgvoip { };
> +
> +  rlottie-tdesktop = callPackage ../development/libraries/rlottie-tdesktop { };

I'm not sure about the naming here as both packages are forks. Maybe `tdesktop-libtgvoip` and `tdesktop-rlottie`? Also it's a bit unfortunate that none of them provide stable releases. An alternative could e.g. be to move them into `../applications/networking/instant-messengers/telegram/` and don't add them to `all-packages.nix` (i.e. directly import them in `kotatogram-desktop`.

Any thoughts on this from other reviewers?
