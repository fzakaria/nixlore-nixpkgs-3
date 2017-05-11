From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix: GlusterFS python tools all have import errors
Date: Thu, 11 May 2017 17:31:07 +0000
Message-ID: <25709.rc116054069@nixpkgs.nixlore.dev>
In-Reply-To: <25709.patch.13eefe13cd71@nixpkgs.nixlore.dev>
References: <25709@nixpkgs.nixlore.dev> <25709.patch.13eefe13cd71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25709#discussion_r116054069
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
> @@ -36,18 +54,68 @@ rec {
> [...]
> +    # which would break if we changed the file name (which is what `wrapProgram` does).
> +    # Luckily, `libexec` scripts are never supposed to be invoked straight from PATH,
> +    # instead they are invoked directly from `gluster` or `glusterd`, which is why it is
> +    # sufficient to set PYTHONPATH for those executables.
> +
> +    wrapProgram $out/share/glusterfs/scripts/eventsdash.py --set PYTHONPATH "$(toPythonPath $out)" --set PATH "$out/bin"
> +
> +    # Tests that the above programs work without import errors.

This is for the `installCheckPhase`. Don't forget to enable it.
