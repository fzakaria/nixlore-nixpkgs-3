From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmvs: init at current master
Date: Thu, 11 May 2017 14:14:08 +0000
Message-ID: <25672.rc116000864@nixpkgs.nixlore.dev>
In-Reply-To: <25672.patch.d4d5039b6843@nixpkgs.nixlore.dev>
References: <25672@nixpkgs.nixlore.dev> <25672.patch.d4d5039b6843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25672#discussion_r116000864
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vcg/default.nix b/pkgs/development/libraries/vcg/default.nix
> @@ -14,7 +14,11 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/include
>      cp -r vcg wrap $out/include
> -    find $out -name \*.h -exec sed -i 's,<eigenlib/,<eigen3/,g' {} \;
> +    find $out -name \*.h -exec sed -i"" \

What is the ```""```?
