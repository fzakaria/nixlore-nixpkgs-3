From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/gnome: update wrapper args example, remove proliferated uses
Date: Wed, 11 Dec 2019 23:34:03 +0000
Message-ID: <75465.rc356891619@nixpkgs.nixlore.dev>
In-Reply-To: <75465.patch.abe3475df8fd@nixpkgs.nixlore.dev>
References: <75465@nixpkgs.nixlore.dev> <75465.patch.abe3475df8fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75465#discussion_r356891619
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/multibootusb/default.nix b/pkgs/applications/misc/multibootusb/default.nix
> @@ -52,16 +52,18 @@ python36Packages.buildPythonApplication rec {
>      python36Packages.six
>    ];
>  
> -  makeWrapperArgs = [
> -    # Firstly, add all necessary QT variables
> -    "\${qtWrapperArgs[@]}"
> +  preFixup = ''

This should be moved after `postInstall`.
