From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Support mopidy on Darwin
Date: Fri, 23 Feb 2018 23:32:13 +0000
Message-ID: <35419.rc170393758@nixpkgs.nixlore.dev>
In-Reply-To: <35419.rc170386001@nixpkgs.nixlore.dev>
References: <35419@nixpkgs.nixlore.dev> <35419.rc170386001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35419#discussion_r170393758
X-GitHub-Login: matthewbauer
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

Yes see 55932c1beca26c7b5b7c259d95f6eb80644150a7 for reasoning. I'm not sure if anything is installed in /etc/ssl by default on macOS though.
