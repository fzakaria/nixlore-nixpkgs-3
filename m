From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 16:54:45 +0000
Message-ID: <75435.rc426282008@nixpkgs.nixlore.dev>
In-Reply-To: <75435.rc426281976@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.rc426281976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426282008
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
> @@ -44,17 +33,15 @@ stdenv.mkDerivation rec {
> [...]
> -    gtk3
> -  ]
> -  ++ stdenv.lib.optional thinkpad openssl
> -  ;
> +  ];
>  
>    mesonFlags = [
>      "-Dudev_rules_dir=${placeholder "out"}/lib/udev/rules.d"

substituteStream(): WARNING: pattern '/bin/echo' doesn't match anything in file 'libfprint/meson.build'
