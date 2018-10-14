From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Sun, 14 Oct 2018 16:27:47 +0000
Message-ID: <45030.rc224999115@nixpkgs.nixlore.dev>
In-Reply-To: <45030.rc224996730@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev> <45030.rc224996730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#discussion_r224999115
X-GitHub-Login: baracoder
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

I disagree: `i686bundled` is used [here](https://github.com/NixOS/nixpkgs/blob/31b056e3d73728663d68b1e1414be1b950bba4bd/pkgs/os-specific/linux/nvidia-x11/builder.sh#L34). Please explain if I am wrong.
Edit: Sorry, was reading params there
