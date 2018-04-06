From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glib: add bin output for gvfs executables
Date: Fri, 06 Apr 2018 00:16:59 +0000
Message-ID: <38486.rc179633733@nixpkgs.nixlore.dev>
In-Reply-To: <38486.rc179631421@nixpkgs.nixlore.dev>
References: <38486@nixpkgs.nixlore.dev> <38486.rc179631421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38486#discussion_r179633733
X-GitHub-Login: dezgeg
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

Yes that's correct. The intention is anybody can write `${pkgs.foo}/bin/bar` in their systemd unit scripts or whatever and have it work.
