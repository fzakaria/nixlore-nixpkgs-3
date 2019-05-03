From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: unstable-2018-10-27 -> 0.9
Date: Fri, 03 May 2019 15:17:41 +0000
Message-ID: <60844.rc280817160@nixpkgs.nixlore.dev>
In-Reply-To: <60844.patch.241063ca8481@nixpkgs.nixlore.dev>
References: <60844@nixpkgs.nixlore.dev> <60844.patch.241063ca8481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60844#discussion_r280817160
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -4,54 +4,44 @@
> [...]
> +  patchPhase = ''
> +    patch -p1 < ${./fix-kernel-include-dir.patch}
> +    substituteInPlace ./src/clang_parser.cpp \
> +      --subst-var-by NIX_KERNEL_SRC '${kernel.dev}/lib/modules/${kernel.modDirVersion}'
>    '';
> 
> +  cmakeFlags =
> +    [ "-DBUILD_TESTING=FALSE" # see https://github.com/iovisor/bpftrace/issues/184

that's more like https://github.com/iovisor/bpftrace/pull/363, isn't it?
