From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] standardnotes: init at 2.3.12
Date: Mon, 29 Oct 2018 12:05:16 +0000
Message-ID: <49370.rc228898210@nixpkgs.nixlore.dev>
In-Reply-To: <49370@nixpkgs.nixlore.dev>
References: <49370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49370#discussion_r228898210
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/standardnotes/standardNotes.nix b/pkgs/applications/editors/standardnotes/standardNotes.nix
> @@ -0,0 +1,31 @@
> [...]
> +  phases = " installPhase";
> +
> +   installPhase = ''
> +    mkdir -p $out/bin
> +    cp $src $out/standardNotes.AppImage
> +    echo "#!usr/bin/env bash" > $out/bin/standardnotes
> +    echo "${appimage-run}/bin/appimage-run $out/standardNotes.AppImage" >> $out/bin/standardnotes
> +    chmod +x $out/bin/standardnotes $out/standardNotes.AppImage

I wouldn't put files at the root of the derivation. You could put the appimage in `$out/libexec/<name>` or `$out/share/<name>` for example.
