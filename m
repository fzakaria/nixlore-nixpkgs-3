From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueberzug: init at 18.1.5
Date: Fri, 13 Dec 2019 03:22:40 +0000
Message-ID: <75442.rc357471231@nixpkgs.nixlore.dev>
In-Reply-To: <75442.patch.b769e338328b@nixpkgs.nixlore.dev>
References: <75442@nixpkgs.nixlore.dev> <75442.patch.b769e338328b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75442#discussion_r357471231
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ueberzug/default.nix b/pkgs/development/python-modules/ueberzug/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = with xorg; [ libX11 libXext ];
> +  propagatedBuildInputs = with python3Packages; [
> +    attrs
> +    docopt
> +    pillow
> +    psutil
> +    xlib
> +  ];

these need to be import individually when in python-modules
```
{ lib, ...
, attrs
 ,   docopt
 ,   pillow
 ,   psutil
 ,   xlib
 , xorg }:

... 

  propagatedBuildInputs = [
    attrs
    docopt
    pillow
    psutil
    xlib
  ];
```
