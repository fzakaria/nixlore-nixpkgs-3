From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 0.10.1 -> 0.12.1
Date: Wed, 28 Dec 2016 23:24:59 +0000
Message-ID: <21469.rc94088284@nixpkgs.nixlore.dev>
In-Reply-To: <21469.patch.4a6918a93b25@nixpkgs.nixlore.dev>
References: <21469@nixpkgs.nixlore.dev> <21469.patch.4a6918a93b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21469#discussion_r94088284
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
> @@ -40,7 +44,178 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    mv bin/* $out/bin
> +    mv bin/* $out/bin # */
> +  '';
> +
> +  passthru.updateScript = writeScript "update-packer" ''

I think this would be better served with a separate .sh file and substituteInPlace for the PATH and what-not. what do you think, @garbas? Seems not good having this in line.
