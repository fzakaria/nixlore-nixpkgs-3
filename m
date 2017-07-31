From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Mon, 31 Jul 2017 07:20:29 +0000
Message-ID: <27790.rc130285753@nixpkgs.nixlore.dev>
In-Reply-To: <27790.patch.faa9afbdfd49@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev> <27790.patch.faa9afbdfd49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#discussion_r130285753
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/masterpdfeditor/default.nix b/pkgs/applications/misc/masterpdfeditor/default.nix
> @@ -0,0 +1,52 @@
> +{ stdenv, fetchurl, glibc, sane-backends, qtbase, qtsvg, libXext, libX11, libXdmcp, libXau, libxcb }:
> +  let
> +    version = "4.2.70";
> +    url = {
> +      "x86_64-linux" = "http://get.code-industry.net/public/master-pdf-editor-${version}_qt5.amd64.tar.gz";
> +    }."${stdenv.system}";
> +    sha1 = {

sha1 is no longer considered secure. Use sha256 or above.
