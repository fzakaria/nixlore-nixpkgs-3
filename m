From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: use buildPackages.which
Date: Fri, 22 Mar 2019 07:29:45 +0000
Message-ID: <58047.rc268059046@nixpkgs.nixlore.dev>
In-Reply-To: <58047.patch.c3c9541fc2d7@nixpkgs.nixlore.dev>
References: <58047@nixpkgs.nixlore.dev> <58047.patch.c3c9541fc2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58047#discussion_r268059046
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libndctl/default.nix b/pkgs/development/libraries/libndctl/default.nix
> @@ -31,7 +32,7 @@ stdenv.mkDerivation rec {
>  
>    patchPhase = ''
>      patchShebangs test
> -    substituteInPlace configure.ac --replace "which" "${which}/bin/which"
> +    substituteInPlace configure.ac --replace "which" "${buildPackages.which}/bin/which"

Does just adding which to `nativeBuildInputs` also works?
