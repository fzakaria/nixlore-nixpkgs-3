From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspell3: add valaSupport
Date: Sat, 07 Jul 2018 10:22:15 +0000
Message-ID: <43129.rc200808661@nixpkgs.nixlore.dev>
In-Reply-To: <43129.patch.27be6c1e2a45@nixpkgs.nixlore.dev>
References: <43129@nixpkgs.nixlore.dev> <43129.patch.27be6c1e2a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43129#discussion_r200808661
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkspell/3.nix b/pkgs/development/libraries/gtkspell/3.nix
> @@ -11,11 +11,14 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ pkgconfig intltool gobjectIntrospection vala_0_40 ];
>    buildInputs = [ aspell gtk3 enchant isocodes ];
>    propagatedBuildInputs = [ enchant ];
>  
> -  configureFlags = [ "--enable-introspection" ];
> +  configureFlags = [
> +    "--enable-introspection"
> +    "--enable-vala=yes"

You can get rid of the yes here too.
