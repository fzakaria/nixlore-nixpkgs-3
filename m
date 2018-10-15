From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 10:08:12 +0000
Message-ID: <48450.rc225108108@nixpkgs.nixlore.dev>
In-Reply-To: <48450.patch.65a81afcf5ef@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev> <48450.patch.65a81afcf5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#discussion_r225108108
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
> @@ -31,10 +30,10 @@ stdenv.mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [ autoreconfHook buildPackages.which buildPackages.stdenv.cc ]
> -                      ++ stdenv.lib.optional useExternalProtoc [ buildProtobuf ];
> +                      ++ (if buildProtobuf == null then [] else [ buildProtobuf ]);

`buildInputs` entries which are null will just be ignored, so you don't need to put this condition here.
