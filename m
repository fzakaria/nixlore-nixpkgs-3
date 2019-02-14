From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 14 Feb 2019 21:36:21 +0000
Message-ID: <51733.rc257022254@nixpkgs.nixlore.dev>
In-Reply-To: <51733.rc256978097@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.rc256978097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r257022254
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/libnvc.nix b/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  nvidia-modprobe = fetchurl {
> +    url = "https://github.com/NVIDIA/nvidia-modprobe/archive/396.51.tar.gz";
> +    sha256 = "082b1jvkg1dij6l7yvmi7vi1fdbmp7jw4snpkw76ggl4lcvn9g15";
> +  };
> +
> +  patches = [ ./libnvc-ldconfig-and-path-fixes.patch ];

I've added some comments here. It's possible there might be a way to make ldconfig work directly, by specifying the search path, the cache file path etc. directly making it writable etc. But that is still two patches, and it has to find exactly these included nvidia_x11 libraries in this version anyway. And also the PATH would still need a patch or wrapping.
