From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: i686bundled only on i686 systems
Date: Thu, 14 Nov 2019 16:00:33 +0000
Message-ID: <73398.rc346398890@nixpkgs.nixlore.dev>
In-Reply-To: <73398.patch.15723d7f40eb@nixpkgs.nixlore.dev>
References: <73398@nixpkgs.nixlore.dev> <73398.patch.15723d7f40eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73398#discussion_r346398890
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -30,7 +30,7 @@ assert ! versionOlder version "391" -> stdenv.hostPlatform.system == "x86_64-lin
>  let
>    nameSuffix = optionalString (!libsOnly) "-${kernel.version}";
>    pkgSuffix = optionalString (versionOlder version "304") "-pkg0";
> -  i686bundled = versionAtLeast version "391";
> +  i686bundled = stdenv.hostPlatform.system == "i686-linux" && versionAtLeast version "391";

If i remember correctly, 391 is the first driver, where nvidia has dropped support for 32bit driver, and the 32bit libraries for steam games and i686 programs run on x64 are bundled in the x64 package.
