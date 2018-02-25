From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks2: add gobjectIntrospection to nativeBuildInputs
Date: Sun, 25 Feb 2018 10:51:37 +0000
Message-ID: <35476.rc170448932@nixpkgs.nixlore.dev>
In-Reply-To: <35476.rc170435289@nixpkgs.nixlore.dev>
References: <35476@nixpkgs.nixlore.dev> <35476.rc170435289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35476#discussion_r170448932
X-GitHub-Login: jfrankenau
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

Ah, missed that one. Should be fixed now.
