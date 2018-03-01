From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Thu, 01 Mar 2018 21:04:32 +0000
Message-ID: <36187.rc171693157@nixpkgs.nixlore.dev>
In-Reply-To: <36187.patch.600b08cf9b4d@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev> <36187.patch.600b08cf9b4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#discussion_r171693157
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
>    # Check that the udev plugin got built.
>    postInstall = stdenv.lib.optional (udev != null) "[ -e $out/lib/dhcpcd/dev/udev.so ]";
>  
> +  postFixup = ''

Add TODO for fixed patched shebangs?
