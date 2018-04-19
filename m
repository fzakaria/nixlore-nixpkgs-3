From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: switch to qt5
Date: Thu, 19 Apr 2018 21:27:58 +0000
Message-ID: <39174.rc182889923@nixpkgs.nixlore.dev>
In-Reply-To: <39174.patch.582774828a3a@nixpkgs.nixlore.dev>
References: <39174@nixpkgs.nixlore.dev> <39174.patch.582774828a3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39174#discussion_r182889923
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gede/default.nix b/pkgs/development/tools/misc/gede/default.nix
> @@ -9,12 +9,14 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ qt4 ctags ];
> +  buildInputs = [ ctags ];
> +
> +  dontUseQmakeConfigure = true;
>  
>    postPatch = ''
> -    sed -i build.py -e 's,qmake-qt4,qmake,'
> +    sed -i build.py -e 's,qmake-qt5,qmake,'

Looking at the `build.py`, this seems unnecessary.
