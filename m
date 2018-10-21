From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble: Fix include install to dev output
Date: Sun, 21 Oct 2018 15:30:19 +0000
Message-ID: <48764.rc226866999@nixpkgs.nixlore.dev>
In-Reply-To: <48764.rc226854769@nixpkgs.nixlore.dev>
References: <48764@nixpkgs.nixlore.dev> <48764.rc226854769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48764#discussion_r226866999
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/marble.nix b/pkgs/applications/kde/marble.nix
> @@ -14,4 +14,7 @@ mkDerivation {
>      qtscript qtsvg qtquickcontrols qtwebkit shared-mime-info krunner kparts
>      knewstuff gpsd
>    ];
> +  preConfigure = ''
> +    cmakeFlags+=" -DINCLUDE_INSTALL_DIR=''${!outputDev}/include"

Failing during install, when we could fail during evaluation, is disrespectful to our users. Not failing is preferable to both.

At the moment, I am maintainer-by-default of this package. Because I'm responsible for providing support for it (what support I can), I would prefer it not fail if possible. If either of you or anyone else wants to take over maintenance of this package, I will defer entirely to that person.
