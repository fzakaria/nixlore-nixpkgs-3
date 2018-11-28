From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm_sensors: 3.4.0 -> 3.5.0
Date: Wed, 28 Nov 2018 20:13:12 +0000
Message-ID: <51117.rc237243985@nixpkgs.nixlore.dev>
In-Reply-To: <51117.patch.8e360534681e@nixpkgs.nixlore.dev>
References: <51117@nixpkgs.nixlore.dev> <51117.patch.8e360534681e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51117#discussion_r237243985
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lm-sensors/default.nix b/pkgs/os-specific/linux/lm-sensors/default.nix
> @@ -7,22 +7,21 @@ assert sensord -> rrdtool != null;
> [...]
> +  version = "3.5.0"; # don't forget to tweak fedoraproject mirror URL hash
>  
>    src = fetchurl {
>      urls = [
>        # "http://dl.lm-sensors.org/lm-sensors/releases/lm_sensors-${version}.tar.bz2" # dead
>        # https://github.com/lm-sensors/lm-sensors/releases/... # only generated tarballs
> -      "https://src.fedoraproject.org/repo/pkgs/lm_sensors/lm_sensors-${version}.tar.bz2/c03675ae9d43d60322110c679416901a/lm_sensors-${version}.tar.bz2"
> +      #"https://src.fedoraproject.org/repo/pkgs/lm_sensors/lm_sensors-${version}.tar.bz2/c03675ae9d43d60322110c679416901a/lm_sensors-${version}.tar.bz2"

Probably it was taking the release commit from https://src.fedoraproject.org/rpms/lm_sensors/commits/
but Fedora is still building v3.4.0 for now: https://koji.fedoraproject.org/koji/packageinfo?packageID=809
