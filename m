From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: incompatible protobuf version
Date: Mon, 22 Apr 2019 21:51:34 +0000
Message-ID: <60062.rc277451009@nixpkgs.nixlore.dev>
In-Reply-To: <60062.patch.4057880a8542@nixpkgs.nixlore.dev>
References: <60062@nixpkgs.nixlore.dev> <60062.patch.4057880a8542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60062#discussion_r277451009
X-GitHub-Login: worldofpeace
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

Can you add a comment with a link to the issue, and that it can probably be dropped in the next release?
