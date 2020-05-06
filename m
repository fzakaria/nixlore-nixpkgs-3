From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.mpris: 0.4 -> 0.5
Date: Wed, 06 May 2020 07:21:30 +0000
Message-ID: <86124.rc420590366@nixpkgs.nixlore.dev>
In-Reply-To: <86124.patch.b0ac6a009b5e@nixpkgs.nixlore.dev>
References: <86124@nixpkgs.nixlore.dev> <86124.patch.b0ac6a009b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86124#discussion_r420590366
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpris.nix b/pkgs/applications/video/mpv/scripts/mpris.nix
> @@ -1,28 +1,42 @@
> [...]
> -    cp mpris.so $out
> -  '';
> +  installFlags = [ "SCRIPTS_DIR=$(out)/share/mpv/scripts" ];
> +
> +  # strip is not run as always in fixup phase because $out is a file and not a
> +  # directory and mpris.so is not located in $out/lib. Hence, to make sure gcc
> +  # is not referenced in the final output, we use `strip` like this instead of
> +  # just copying it. See:

this is outdated
