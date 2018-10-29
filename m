From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] standardnotes: init at 2.3.12
Date: Mon, 29 Oct 2018 15:26:17 +0000
Message-ID: <49370.rc228974548@nixpkgs.nixlore.dev>
In-Reply-To: <49370.rc228896912@nixpkgs.nixlore.dev>
References: <49370@nixpkgs.nixlore.dev> <49370.rc228896912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49370#discussion_r228974548
X-GitHub-Login: Synthetica9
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

Or alternatively, if you are doing anything bash-specific, use `${bash}/bin/bash`.
