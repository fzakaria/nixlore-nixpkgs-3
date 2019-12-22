From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] golden-cheetah: Add libusb (ANT+ sensors), 3.5-DEV1903 -> 3.5-RC2X
Date: Sun, 22 Dec 2019 18:31:17 +0000
Message-ID: <76172.rc360721708@nixpkgs.nixlore.dev>
In-Reply-To: <76172.patch.358ab81ffffc@nixpkgs.nixlore.dev>
References: <76172@nixpkgs.nixlore.dev> <76172.patch.358ab81ffffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76172#discussion_r360721708
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/golden-cheetah/default.nix b/pkgs/applications/misc/golden-cheetah/default.nix
> @@ -56,8 +56,7 @@ in mkDerivation rec {
>      runHook postInstall
>    '';
>  
> -  # RCC: Error in 'Resources/application.qrc': Cannot find file 'translations/gc_fr.qm'
> -  enableParallelBuilding = false;
> +  enableParallelBuilding = true;

Can remove this line completely, already set in setupHook:
https://github.com/NixOS/nixpkgs/blob/323c2ba6b7c64ce942ec33b1e9545c352baa4404/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh#L26-L29
