From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: enable working, fix fixable, disable broken tests
Date: Thu, 09 Aug 2018 17:54:27 +0000
Message-ID: <44825.rc209022801@nixpkgs.nixlore.dev>
In-Reply-To: <44825.patch.1563671e8833@nixpkgs.nixlore.dev>
References: <44825@nixpkgs.nixlore.dev> <44825.patch.1563671e8833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44825#discussion_r209022801
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parted/default.nix b/pkgs/tools/misc/parted/default.nix
> @@ -45,10 +44,12 @@ stdenv.mkDerivation rec {
> [...]
> -    stdenv.lib.optionalString doCheck
> -      # The `t0400-loop-clobber-infloop.sh' test wants `mkswap'.
> -      "export PATH=\"${utillinux}/sbin:$PATH\"";
> +  checkInputs = [ check perl python2 ];
> +
> +  # The `t0400-loop-clobber-infloop.sh' test wants `mkswap'.
> +  preCheck = ''
> +    export PATH=${utillinux}/sbin:$PATH

This should no longer be needed, sbin is a symlink to bin.
