From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: remove outdated workaround; pythonPackages.pythonnet: 2.3.0 -> 2.4.0
Date: Wed, 07 Aug 2019 14:47:08 +0000
Message-ID: <65875.rc311595523@nixpkgs.nixlore.dev>
In-Reply-To: <65875.patch.8856f91c1ce2@nixpkgs.nixlore.dev>
References: <65875@nixpkgs.nixlore.dev> <65875.patch.8856f91c1ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65875#discussion_r311595523
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mono/generic.nix b/pkgs/development/compilers/mono/generic.nix
> @@ -20,9 +22,6 @@ stdenv.mkDerivation rec {
>  
>    NIX_LDFLAGS = if stdenv.isDarwin then "" else "-lgcc_s" ;
>  
> -  # To overcome the bug https://bugzilla.novell.com/show_bug.cgi?id=644723
> -  dontDisableStatic = true;

Won't this impact previous (<6) version of mono?
