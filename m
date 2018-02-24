From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Support mopidy on Darwin
Date: Sat, 24 Feb 2018 05:22:31 +0000
Message-ID: <35419.rc170411976@nixpkgs.nixlore.dev>
In-Reply-To: <35419.rc170386001@nixpkgs.nixlore.dev>
References: <35419@nixpkgs.nixlore.dev> <35419.rc170386001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35419#discussion_r170411976
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib-networking/default.nix b/pkgs/development/libraries/glib-networking/default.nix
> @@ -15,7 +15,9 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ]; # to deal with propagatedBuildInputs
>  
> -  configureFlags = "--with-ca-certificates=/etc/ssl/certs/ca-certificates.crt";
> +  configureFlags = "--with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt";

As far as I know, macOS uses a patched OpenSSL, which looks for the keys in KeyChain. So there really is no certificates file. Homebrew handles this by generating OpenSSL certificate bundle from KeyChain on install.  Macports seems to just use curl ca-certs.

It seems like they are only updated when those packages are reinstalled. It might break the philosophy of Nix (as far as I understand it), but should there be a way to keep up an external state for this situation?
