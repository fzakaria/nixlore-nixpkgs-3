From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 02:26:14 +0000
Message-ID: <38149.rc178446469@nixpkgs.nixlore.dev>
In-Reply-To: <38149.patch.edd17a0cabef@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.patch.edd17a0cabef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178446469
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
> @@ -15,24 +15,28 @@ stdenv.mkDerivation rec {
> [...]
>  
>    propagatedBuildInputs = [ gstreamer ];
>  
> +  preConfigure = ''
> +    patchShebangs .
> +  '';
> +
>    configureFlags = if stdenv.isDarwin then [

Can be removed.
