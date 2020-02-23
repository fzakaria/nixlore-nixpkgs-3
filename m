From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdrop: 2018-11-13 -> 2019-10-04
Date: Sun, 23 Feb 2020 18:08:15 +0000
Message-ID: <72827.rc383025853@nixpkgs.nixlore.dev>
In-Reply-To: <72827.rc383023130@nixpkgs.nixlore.dev>
References: <72827@nixpkgs.nixlore.dev> <72827.rc383023130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72827#discussion_r383025853
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tdrop/default.nix b/pkgs/applications/misc/tdrop/default.nix
> @@ -1,24 +1,34 @@
> [...]
> +  postInstall = let
> +    binPath = lib.makeBinPath [
> +      xwininfo
> +      xdotool
> +      xprop
> +      gawk
> +      coreutils
> +      gnugrep

They're used in the script. Sorry, I don't really understand what you suggest.
