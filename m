From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Convert generate-libreoffice-srcs from Bash to Python
Date: Tue, 20 Sep 2016 09:47:26 +0000
Message-ID: <18755.rc79572608@nixpkgs.nixlore.dev>
In-Reply-To: <18755.rc79328064@nixpkgs.nixlore.dev>
References: <18755@nixpkgs.nixlore.dev> <18755.rc79328064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18755#discussion_r79572608
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default-gen-shell.nix b/pkgs/applications/office/libreoffice/default-gen-shell.nix
> @@ -19,9 +19,11 @@ stdenv.mkDerivation {
> [...]
>    };
>  
> +  buildInputs = [ python36 ];
> +
>    shellHook = ''
>      function generate {
> -      ./generate-libreoffice-srcs.sh | tee libreoffice-srcs.nix
> +      python3 generate-libreoffice-srcs.py > libreoffice-srcs.nix

This is what happens in the current version.
