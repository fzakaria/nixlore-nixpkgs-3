From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Sun, 14 Oct 2018 16:30:14 +0000
Message-ID: <45030.rc224999184@nixpkgs.nixlore.dev>
In-Reply-To: <45030.rc224996730@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev> <45030.rc224996730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#discussion_r224999184
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -23,35 +23,42 @@
> [...]
>  assert (!libsOnly) -> kernel != null;
> +assert (versionOlder version "391") -> sha256_32bit != null;
> +assert !(versionOlder version "391") -> stdenv.hostPlatform.system == "x86_64-linux";
>  
>  let
>    nameSuffix = optionalString (!libsOnly) "-${kernel.version}";
>    pkgSuffix = optionalString (versionOlder version "304") "-pkg0";
> +  i686bundled = (versionAtLeast version "391");

I just mean to remove the parentheses, like this:
```nix
i686bundled = versionAtLeast version "391";
```
