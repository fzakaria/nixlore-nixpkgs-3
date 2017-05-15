From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix: GlusterFS python tools all have import errors
Date: Mon, 15 May 2017 08:03:55 +0000
Message-ID: <25709.rc116430890@nixpkgs.nixlore.dev>
In-Reply-To: <25709.patch.13eefe13cd71@nixpkgs.nixlore.dev>
References: <25709@nixpkgs.nixlore.dev> <25709.patch.13eefe13cd71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25709#discussion_r116430890
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
> @@ -36,18 +81,78 @@ rec {
> [...]
> +    GLUSTER_LD_LIBRARY_PATH="$out/lib"
> +
> +    wrapProgram $out/bin/glusterd --set PATH "$GLUSTER_PATH" --set PYTHONPATH "$GLUSTER_PYTHONPATH" --set LD_LIBRARY_PATH "$GLUSTER_LD_LIBRARY_PATH"
> +    wrapProgram $out/bin/gluster --set PATH "$GLUSTER_PATH" --set PYTHONPATH "$GLUSTER_PYTHONPATH" --set LD_LIBRARY_PATH "$GLUSTER_LD_LIBRARY_PATH"
> +    wrapProgram $out/sbin/mount.glusterfs --set PATH "$GLUSTER_PATH" --set PYTHONPATH "$GLUSTER_PYTHONPATH" --set LD_LIBRARY_PATH "$GLUSTER_LD_LIBRARY_PATH"
> +
> +    # Set Python environment for the Python based utilities.
> +    # It would be nice if there was a better way to do this, automatically for all of them.

Would checking for `#! …/python` be a good way to perform a sanity check that nothing obvious is missed?
