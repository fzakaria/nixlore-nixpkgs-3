From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Wed, 27 May 2020 15:04:17 +0000
Message-ID: <88950.rc431212352@nixpkgs.nixlore.dev>
In-Reply-To: <88950.rc430646227@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.rc430646227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r431212352
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/ardour5.nix b/pkgs/applications/audio/ardour/ardour5.nix
> @@ -0,0 +1,163 @@
> [...]
> +  # be available. Since this is an unzipped tarball fetched from github we
> +  # have to do that ourself.
> +  postPatch = ''
> +    printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = \"${tag}-${builtins.substring 0 8 src.rev}\"; }\n' > libs/ardour/revision.cc
> +    patchShebangs ./tools/
> +  '';
> +
> +  postInstall = ''

Seems like at least the freedesktop file is not supposed to be installed by the wscript:
https://github.com/Ardour/ardour/blob/58a5e256a9df97903b59f53f43aef6e4a52febcc/wscript#L774
