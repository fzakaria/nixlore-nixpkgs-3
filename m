From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: allow alternate compression methods
Date: Mon, 19 Mar 2018 14:10:13 +0000
Message-ID: <37288.rc175447142@nixpkgs.nixlore.dev>
In-Reply-To: <37288.rc175446024@nixpkgs.nixlore.dev>
References: <37288@nixpkgs.nixlore.dev> <37288.rc175446024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37288#discussion_r175447142
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.nix b/nixos/lib/make-system-tarball.nix
> @@ -21,14 +21,33 @@
> [...]
>    name = "tarball";
>    builder = ./make-system-tarball.sh;
> -  buildInputs = [perl xz];
> +  buildInputs = [ perl (inputMap.${compression}) ];
>  
> -  inherit fileName pathsFromGraph extraArgs extraCommands;
> +  inherit fileName pathsFromGraph extraArgs extraCommands compressorFlags;
> +  compression = if (compression == "none") then "cat" else compression;

`inputMap` is a list of derivations to have in `buildInputs`, but this one is a string, what command to pipe the tar file thru, i would need a 3rd mapping
