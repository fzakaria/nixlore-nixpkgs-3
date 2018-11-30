From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromiumOzone: init new chromium derivative package for Wayland
Date: Fri, 30 Nov 2018 11:21:22 +0000
Message-ID: <50486.rc237828103@nixpkgs.nixlore.dev>
In-Reply-To: <50486.patch.60c832151234@nixpkgs.nixlore.dev>
References: <50486@nixpkgs.nixlore.dev> <50486.patch.60c832151234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50486#discussion_r237828103
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -113,7 +117,7 @@ let
>        ninja which python2Packages.python perl pkgconfig
>        python2Packages.ply python2Packages.jinja2 nodejs
>        gnutar
> -    ];
> +    ] ++ optional (versionAtLeast version "72") jdk;

this can probably be dropped since `jdk.jre` is in `buildInputs` now...
