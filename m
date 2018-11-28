From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm_sensors: 3.4.0 -> 3.5.0
Date: Wed, 28 Nov 2018 20:14:40 +0000
Message-ID: <51117.rc237244470@nixpkgs.nixlore.dev>
In-Reply-To: <51117.patch.8e360534681e@nixpkgs.nixlore.dev>
References: <51117@nixpkgs.nixlore.dev> <51117.patch.8e360534681e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51117#discussion_r237244470
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lm-sensors/default.nix b/pkgs/os-specific/linux/lm-sensors/default.nix
> @@ -7,22 +7,21 @@ assert sensord -> rrdtool != null;
> [...]
>  
>    src = fetchurl {
>      urls = [
>        # "http://dl.lm-sensors.org/lm-sensors/releases/lm_sensors-${version}.tar.bz2" # dead
>        # https://github.com/lm-sensors/lm-sensors/releases/... # only generated tarballs
> -      "https://src.fedoraproject.org/repo/pkgs/lm_sensors/lm_sensors-${version}.tar.bz2/c03675ae9d43d60322110c679416901a/lm_sensors-${version}.tar.bz2"
> +      #"https://src.fedoraproject.org/repo/pkgs/lm_sensors/lm_sensors-${version}.tar.bz2/c03675ae9d43d60322110c679416901a/lm_sensors-${version}.tar.bz2"
> +      https://github.com/lm-sensors/lm-sensors/archive/V3-5-0.tar.gz # only generated tarballs

That's the real upstream source from https://hwmon.wiki.kernel.org/lm_sensors and should come first
**But** this is not a stable URL for `fetchurl` (GitHub generated archive) so rather use `fetchzip` and compute the SHA hash over the unpacked content
