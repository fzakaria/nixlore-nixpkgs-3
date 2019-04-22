From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: incompatible protobuf version
Date: Mon, 22 Apr 2019 21:58:02 +0000
Message-ID: <60062.rc277452734@nixpkgs.nixlore.dev>
In-Reply-To: <60062.rc277451009@nixpkgs.nixlore.dev>
References: <60062@nixpkgs.nixlore.dev> <60062.rc277451009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60062#discussion_r277452734
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -22,7 +22,7 @@ let
>      nativeBuildInputs = [ pkgconfig python ]
>        ++ { qt4 = [ qmake4Hook ]; qt5 = [ qt5.qmake ]; }."qt${toString source.qtVersion}"
>        ++ (overrides.nativeBuildInputs or [ ]);
> -    buildInputs = [ boost protobuf avahi ]
> +    buildInputs = [ boost protobuf3_6 avahi ]

is this good ?
