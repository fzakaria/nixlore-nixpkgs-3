From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix: GlusterFS python tools all have import errors
Date: Thu, 11 May 2017 17:26:08 +0000
Message-ID: <25709.rc116052973@nixpkgs.nixlore.dev>
In-Reply-To: <25709.patch.13eefe13cd71@nixpkgs.nixlore.dev>
References: <25709@nixpkgs.nixlore.dev> <25709.patch.13eefe13cd71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25709#discussion_r116052973
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
> @@ -1,20 +1,38 @@
> [...]
> +      pkgs.prettytable
> +      pkgs.requests
> +      pkgs.xattr
> +    ]))
> +    # NOTE: `python2` has to be *AFTER* the above `python2.withPackages`,
> +    #       to ensure that the packages are available but the `toPythonPath`
> +    #       shell function used in `postFixup` is also still available.
> +    python2

Interesting solution. Perhaps we should move `addPythonPath` and `toPythonPath` into a derivation although I hope we can get rid of it in the future.
