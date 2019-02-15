From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11docker: init at 5.4.1
Date: Fri, 15 Feb 2019 21:44:25 +0000
Message-ID: <55723.rc257401281@nixpkgs.nixlore.dev>
In-Reply-To: <55723.patch.346df14000fa@nixpkgs.nixlore.dev>
References: <55723@nixpkgs.nixlore.dev> <55723.patch.346df14000fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55723#discussion_r257401281
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/nx-libs/default.nix b/pkgs/tools/X11/nx-libs/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    xorg.libXcomposite xorg.libXdamage xorg.libXdmcp xorg.libXext xorg.libXfont2
> +    xorg.libXinerama xorg.libXpm xorg.libXrandr xorg.libXtst xorg.pixman
> +    xorg.xkbcomp xorg.xkeyboardconfig ];
> +
> +  enableParallelBuilding = true;
> +
> +  postPatch = ''
> +    find . -type f -executable -exec sed -i 's|^#!/bin/bash$|#!${bash}/bin/bash|g' {} \;

This can be achieved with the `patchShebangs` script which should be done for scripts in the store path in the fixup phase automatically.
