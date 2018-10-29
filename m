From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] standardnotes: init at 2.3.12
Date: Mon, 29 Oct 2018 12:00:23 +0000
Message-ID: <49370.rc228896912@nixpkgs.nixlore.dev>
In-Reply-To: <49370@nixpkgs.nixlore.dev>
References: <49370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49370#discussion_r228896912
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/standardnotes/standardNotes.nix b/pkgs/applications/editors/standardnotes/standardNotes.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ appimage-run  ];
> +
> +  phases = " installPhase";
> +
> +   installPhase = ''
> +    mkdir -p $out/bin
> +    cp $src $out/standardNotes.AppImage
> +    echo "#!usr/bin/env bash" > $out/bin/standardnotes

use `#!/bin/sh` instead of bash. It does not depend on the PATH and is guaranteed to exist by posix.
