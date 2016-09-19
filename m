From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Convert generate-libreoffice-srcs from Bash to Python
Date: Mon, 19 Sep 2016 06:46:33 +0000
Message-ID: <18755.rc79333694@nixpkgs.nixlore.dev>
In-Reply-To: <18755.patch.754836ab4c91@nixpkgs.nixlore.dev>
References: <18755@nixpkgs.nixlore.dev> <18755.patch.754836ab4c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18755#discussion_r79333694
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default-gen-shell.nix b/pkgs/applications/office/libreoffice/default-gen-shell.nix
> @@ -19,9 +19,11 @@ stdenv.mkDerivation {
>      builder = ./download-list-builder.sh;
>    };
>  
> +  buildInputs = [ python36 ];

Why use a pre-release of Python 3.6? Please use `python3` which at this time refers to `python35`.
