From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Itk: 5.0.1 -> 5.1.0
Date: Tue, 28 Apr 2020 03:52:13 +0000
Message-ID: <86142.rc416306769@nixpkgs.nixlore.dev>
In-Reply-To: <86142.patch.5caa76705bd8@nixpkgs.nixlore.dev>
References: <86142@nixpkgs.nixlore.dev> <86142.patch.5caa76705bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86142#discussion_r416306769
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/elastix/default.nix b/pkgs/development/libraries/science/biology/elastix/default.nix
> @@ -11,10 +11,24 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +
>    nativeBuildInputs = [ cmake python3 ];
>    buildInputs = [ itk ];
>  
> -  doCheck = true;
> +  doCheck = !stdenv.isDarwin;  # usual dynamic linker issues

What do you mean by usual issues? Can we resolve with `preCheck = "export DYLD_LIBRARY_PATH ...`?
