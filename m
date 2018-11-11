From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.1.0 -> 1.1.2
Date: Sun, 11 Nov 2018 15:26:52 +0000
Message-ID: <50226.rc232492242@nixpkgs.nixlore.dev>
In-Reply-To: <50226.patch.6c2050fd9cc5@nixpkgs.nixlore.dev>
References: <50226@nixpkgs.nixlore.dev> <50226.patch.6c2050fd9cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50226#discussion_r232492242
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -20,21 +20,34 @@
> [...]
> -    # NOTE: 2018-04-26: HandBrake compilation (1.1.0) requires a patch of LibAV (12.3) from HandBrake team. This patch not went LibAV upstream.
>      patches = (super.patches or []) ++ [(
> +      # NOTE: 2018-04-26: HandBrake compilation (1.1.0) requires
> +      # a patch of LibAV (12.3) from HandBrake team. This patch
> +      # not went LibAV upstream.
>        fetchurl {
> -        url = ''https://raw.githubusercontent.com/HandBrake/HandBrake/9e1f245708a157231c427c0ef9b91729d59a30e1/contrib/ffmpeg/A21-mp4-sdtp.patch'';
> +        url = ''https://raw.githubusercontent.com/HandBrake/HandBrake/1.1.x/contrib/ffmpeg/A21-mp4-sdtp.patch'';

Can you use `"https://github.com/HandBrake/HandBrake/raw/1.1.2/contrib/ffmpeg/A21-mp4-sdtp.patch"`? `1.1.x` is a branch name, which is not immutable (well tags are not either, but at least they are assumed to be so).
