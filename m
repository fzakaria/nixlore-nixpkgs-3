From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cool-retro-term: fix on darwin
Date: Tue, 11 Dec 2018 17:36:43 +0000
Message-ID: <51830.rc240717340@nixpkgs.nixlore.dev>
In-Reply-To: <51830.patch.7f82302b8ee7@nixpkgs.nixlore.dev>
References: <51830@nixpkgs.nixlore.dev> <51830.patch.7f82302b8ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51830#discussion_r240717340
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cool-retro-term/default.nix b/pkgs/applications/misc/cool-retro-term/default.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
>      sed -i -e '/qmltermwidget/d' cool-retro-term.pro
>    '';
>  
> -  buildInputs = [ qtbase qtquick1 qmltermwidget qtquickcontrols qtgraphicaleffects ];
> +  buildInputs = [ qtbase qtquick1 qmltermwidget qtquickcontrols qtgraphicaleffects qtdeclarative makeWrapper ];

`makeWrapper` should be in `nativeBuildInputs` instead
