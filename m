From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsecurelock: add extra derivation parameter and NixOS module
Date: Fri, 05 Oct 2018 03:55:48 +0000
Message-ID: <47263.rc222886356@nixpkgs.nixlore.dev>
In-Reply-To: <47263.patch.6bcd904189b5@nixpkgs.nixlore.dev>
References: <47263@nixpkgs.nixlore.dev> <47263.patch.6bcd904189b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47263#discussion_r222886356
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xsecurelock/default.nix b/pkgs/tools/X11/xsecurelock/default.nix
> @@ -19,6 +38,13 @@ stdenv.mkDerivation rec {
>      apacheHttpd imagemagick pamtester
>    ];
>  
> +  # Allow adding extra modules to the helper directory
> +  postInstall =
> +    let
> +      copyHelper = path: "cp -v ${path} $out/libexec/xsecurelock/";

The problem with doing this is we have to rebuild with every new module. Instead, I would recommend patching xsecurelock so that HELPER_PATH is ```/run/curren-system/sw``` that way modules can just go into systemPackages.
