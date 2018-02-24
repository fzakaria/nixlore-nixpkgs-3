From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks2: add gobjectIntrospection to nativeBuildInputs
Date: Sat, 24 Feb 2018 22:59:09 +0000
Message-ID: <35476.rc170435289@nixpkgs.nixlore.dev>
In-Reply-To: <35476.patch.2cc5ac2299ab@nixpkgs.nixlore.dev>
References: <35476@nixpkgs.nixlore.dev> <35476.patch.2cc5ac2299ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35476#discussion_r170435289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
> @@ -38,6 +39,11 @@ stdenv.mkDerivation rec {
>      "--with-udevdir=$(out)/lib/udev"
>    ];
>  
> +  makeFlags = [
> +    "INTROSPECTION_GIRDIR=$(out)/share/gir-1.0"

The GIR file is moved in `gobjectIntrospection` setup hook but we should still use `dev` instead of `out` here.
