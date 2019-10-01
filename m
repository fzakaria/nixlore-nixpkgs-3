From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwallet-pam: wrap pam_kwallet_init
Date: Tue, 01 Oct 2019 02:31:51 +0000
Message-ID: <70140.rc329858982@nixpkgs.nixlore.dev>
In-Reply-To: <70140.patch.a296cc254f68@nixpkgs.nixlore.dev>
References: <70140@nixpkgs.nixlore.dev> <70140.patch.a296cc254f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70140#discussion_r329858982
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwallet-pam.nix b/pkgs/desktops/plasma-5/kwallet-pam.nix
> @@ -4,7 +4,8 @@ mkDerivation {
>    name = "kwallet-pam";
>    nativeBuildInputs = [ extra-cmake-modules ];
>    buildInputs = [ pam socat libgcrypt qtbase kwallet ];
> -  postPatch = ''
> -    sed -i pam_kwallet_init -e "s|socat|${lib.getBin socat}/bin/socat|"
> +  qtWrapperArgs = [ "--prefix PATH : ${lib.getBin socat}/bin" ];

Can we add a `dontWrapQtApps = true;`?
Just to make it clear `pam_kwallet_init` is a script and we have to wrap manually.
