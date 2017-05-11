From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix: GlusterFS python tools all have import errors
Date: Thu, 11 May 2017 17:22:50 +0000
Message-ID: <25709.rc116052200@nixpkgs.nixlore.dev>
In-Reply-To: <25709.patch.13eefe13cd71@nixpkgs.nixlore.dev>
References: <25709@nixpkgs.nixlore.dev> <25709.patch.13eefe13cd71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25709#discussion_r116052200
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
> @@ -36,18 +54,68 @@ rec {
> [...]
>      rm -r $out/nix
> +    '';
> +
> +  # Below we run Python programs. That generates .pyc/.pyo files.
> +  # By default they are indeterministic because such files contain time stamps
> +  # (see https://nedbatchelder.com/blog/200804/the_structure_of_pyc_files.html).
> +  # So we use the same environment variables as in
> +  #   https://github.com/NixOS/nixpkgs/blob/249b34aadca7038207492f29142a3456d0cecec3/pkgs/development/interpreters/python/mk-python-derivation.nix#L61

please refer instead or also to https://github.com/NixOS/nixpkgs/issues/25707
