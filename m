From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgnurl: 7.54.1 -> 7.61.1.
Date: Mon, 22 Oct 2018 15:19:22 +0000
Message-ID: <48792.rc227020646@nixpkgs.nixlore.dev>
In-Reply-To: <48792.patch.bf9412fe9700@nixpkgs.nixlore.dev>
References: <48792@nixpkgs.nixlore.dev> <48792.patch.bf9412fe9700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48792#discussion_r227020646
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnurl/default.nix b/pkgs/development/libraries/libgnurl/default.nix
> @@ -1,38 +1,30 @@
> [...]
> +  version = "7.61.1";
>  
>    name = "libgnurl-${version}";
>  
>    src = fetchurl {
> -    url = "https://gnunet.org/sites/default/files/gnurl-${version}.tar.bz2";
> -    sha256 = "0szbj352h95sgc9kbx9wzkgjksmg3g5k6cvlc7hz3wrbdh5gb0a4";
> +    url = "https://ftp.gnu.org/gnu/gnunet/gnurl-${version}.tar.gz";

Please use `url = "mirror://gnu/gnunet/..."` here. This automatically uses a mirror list provided in nixpkgs, see [here](https://github.com/NixOS/nixpkgs/blob/d35c7f9a914c17fcca4839593250d906de1afa24/pkgs/build-support/fetchurl/mirrors.nix#L29).
