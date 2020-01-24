From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Fri, 24 Jan 2020 21:40:26 +0000
Message-ID: <75210.rc370854685@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc370838349@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc370838349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r370854685
X-GitHub-Login: ilya-fedin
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

libtgvoip upstream is dead and tdesktop's libtgvoip is the new upstream de-facto
I can enable bundling of rlottie
