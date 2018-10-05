From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsecurelock: add extra derivation parameter and NixOS module
Date: Fri, 05 Oct 2018 07:32:39 +0000
Message-ID: <47263.rc222915046@nixpkgs.nixlore.dev>
In-Reply-To: <47263.rc222886356@nixpkgs.nixlore.dev>
References: <47263@nixpkgs.nixlore.dev> <47263.rc222886356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47263#discussion_r222915046
X-GitHub-Login: andrew-d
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

Does that break when you don't have the package installed system-wide, though? Since it's a compile-time option, I think that means that if you're installing this using `nix-env -i`, `xsecurelock` won't be able to find any helpers since they'll be in `/nix/var/nix/profiles/`?
