From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use upstream units for mdadm
Date: Tue, 30 Jul 2019 07:42:38 +0000
Message-ID: <65376.rc308575582@nixpkgs.nixlore.dev>
In-Reply-To: <65376.patch.b9b27912ce1c@nixpkgs.nixlore.dev>
References: <65376@nixpkgs.nixlore.dev> <65376.patch.b9b27912ce1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65376#discussion_r308575582
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
> @@ -8,26 +8,36 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ groff ];
>  
> -  preConfigure = ''
> +  postPatch = ''
>      sed -e 's@/lib/udev@''${out}/lib/udev@' \
>          -e 's@ -Werror @ @' \
>          -e 's@/usr/sbin/sendmail@${system-sendmail}@' -i Makefile
> +    ls *.rules | xargs -l sed -i \

Why not `sed -i ... *.rules`?
