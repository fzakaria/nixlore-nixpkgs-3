From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broadcom-sta: Support linux-4.8
Date: Sat, 15 Oct 2016 12:07:53 +0000
Message-ID: <19577.rc83530957@nixpkgs.nixlore.dev>
In-Reply-To: <19577.patch.37bc2c0bbff1@nixpkgs.nixlore.dev>
References: <19577@nixpkgs.nixlore.dev> <19577.patch.37bc2c0bbff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19577#discussion_r83530957
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation {
>  
>    src = fetchurl {
>      url = "http://www.broadcom.com/docs/linux_sta/${tarball}";
> -    sha256 = hashes.${stdenv.system};
> +    sha256 = hashes."${stdenv.system}";

This is to fix syntax highlighting.
