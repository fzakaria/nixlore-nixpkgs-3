From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.mpris: 0.4 -> 0.5
Date: Mon, 04 May 2020 12:34:45 +0000
Message-ID: <86124.rc419401989@nixpkgs.nixlore.dev>
In-Reply-To: <86124.rc419342375@nixpkgs.nixlore.dev>
References: <86124@nixpkgs.nixlore.dev> <86124.rc419342375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86124#discussion_r419401989
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpris.nix b/pkgs/applications/video/mpv/scripts/mpris.nix
> @@ -1,28 +1,42 @@
> [...]
>      rev = version;
> -    sha256 = "1fr3jvja8s2gdpx8qyk9r17977flms3qpm8zci62nd9r5wjdvr5i";
> +    sha256 = "07p6li5z38pkfd40029ag2jqx917vyl3ng5p2i4v5a0af14slcnk";
>    };
> +  # Enables to "make SCRIPTS_DIR=... install" https://github.com/hoyon/mpv-mpris/pull/38
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/hoyon/mpv-mpris/pull/38.patch";

I mean, for e.g, the previous last commit of this PR is still alive: https://github.com/NixOS/nixpkgs/commit/595ad51476b3847a46eff4c638aa2635a8be1d8f.patch
