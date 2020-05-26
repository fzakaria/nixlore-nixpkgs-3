From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Tue, 26 May 2020 19:13:50 +0000
Message-ID: <88950.rc430646227@nixpkgs.nixlore.dev>
In-Reply-To: <88950@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r430646227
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

@x42 Should the wscript do this in theory?  
If yes, any idea why it doesn't here?
If no, why not?
