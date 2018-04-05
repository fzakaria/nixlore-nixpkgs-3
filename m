From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glib: add bin output for gvfs executables
Date: Thu, 05 Apr 2018 23:57:11 +0000
Message-ID: <38486.rc179631421@nixpkgs.nixlore.dev>
In-Reply-To: <38486.patch.9d6ac12f3935@nixpkgs.nixlore.dev>
References: <38486@nixpkgs.nixlore.dev> <38486.patch.9d6ac12f3935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38486#discussion_r179631421
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
>      ++ optional doCheck ./skip-timer-test.patch
>      ++ [ ./schema-override-variable.patch ];
>  
> -  outputs = [ "out" "dev" "devdoc" ];
> +  outputs = [ "bin" "out" "dev" "devdoc" ];

Though I am not sure if the `bin` output should be the primary one. cc @vcunat
