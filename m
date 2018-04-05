From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glib: add bin output for gvfs executables
Date: Thu, 05 Apr 2018 20:49:37 +0000
Message-ID: <38486.rc179596437@nixpkgs.nixlore.dev>
In-Reply-To: <38486.patch.9d6ac12f3935@nixpkgs.nixlore.dev>
References: <38486@nixpkgs.nixlore.dev> <38486.patch.9d6ac12f3935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38486#discussion_r179596437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -106,12 +106,15 @@ stdenv.mkDerivation rec {
>    DETERMINISTIC_BUILD = 1;
>  
>    postInstall = ''
> +    # needed by gvfs binaries
> +    mkdir -p $out/bin
> +    mv $dev/bin/gio $out/bin

I think bin output would be a best place for system utilities like `gio` and `gsettings`.
