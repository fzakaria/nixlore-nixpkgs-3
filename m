From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Thu, 21 Dec 2017 22:56:49 +0000
Message-ID: <32954.rc158397206@nixpkgs.nixlore.dev>
In-Reply-To: <32954.patch.87acb2b9fdb9@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev> <32954.patch.87acb2b9fdb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#discussion_r158397206
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -64,6 +65,25 @@ stdenv.mkDerivation ({
> [...]
> +        (otherwise the loader would refuse libc).
> +        Note that glibc will fully work only on their heavily patched kernels
> +        and we lose early mismatch detection on 2.6.32.
> +
> +        On major glibc updates we should check that the patched kernel supports
> +        all the required features.  ATM it's verified up to glibc-2.26-115.
> +        # HOWTO: check glibc sources for changes in kernel requirements
> +        git log -p glibc-2.25.. sysdeps/unix/sysv/linux/x86_64/kernel-features.h sysdeps/unix/sysv/linux/kernel-features.h

Did you do `git checkout release/2.26/master` before `git log`? Is 115 the number of commits in that branch since `glibc-2.26` tag? Shouldn't `git log -p` be called with `glibc-2.26..`?
