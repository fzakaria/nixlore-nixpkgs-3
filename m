From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 21 Feb 2019 14:02:10 +0000
Message-ID: <51733.rc258938930@nixpkgs.nixlore.dev>
In-Reply-To: <51733.rc258878289@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.rc258878289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r258938930
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -172,6 +172,11 @@ in
>      environment.systemPackages = [ nvidia_x11.bin nvidia_x11.settings ]
>        ++ lib.filter (p: p != null) [ nvidia_x11.persistenced ];
>  
> +    systemd.tmpfiles.rules = [
> +      "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin"

No, you are right. I have gated it with the same flag.
