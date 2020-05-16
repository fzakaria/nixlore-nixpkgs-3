From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: Use python3 instead of python2
Date: Sat, 16 May 2020 23:16:08 +0000
Message-ID: <87846.rc426199475@nixpkgs.nixlore.dev>
In-Reply-To: <87846.rc426197375@nixpkgs.nixlore.dev>
References: <87846@nixpkgs.nixlore.dev> <87846.rc426197375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87846#discussion_r426199475
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/openbox/default.nix b/pkgs/applications/window-managers/openbox/default.nix
> @@ -22,15 +27,37 @@ stdenv.mkDerivation rec {
> [...]
> +    repo = "openbox";
> +    rev = "release-${version}";
> +    sha256 = "0k9ad731xf3l1zi3mf6ac80pal9azz4siwsv1zzg9qniksm2v0fn";
>    };
>  
> +  patches = [
> +    # Add python3 support
> +    (fetchpatch {

Ah, this helps avoid a lot of the problems. Seems everything falls into place now.
