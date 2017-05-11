From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix: GlusterFS python tools all have import errors
Date: Thu, 11 May 2017 17:29:08 +0000
Message-ID: <25709.rc116053651@nixpkgs.nixlore.dev>
In-Reply-To: <25709.rc116053266@nixpkgs.nixlore.dev>
References: <25709@nixpkgs.nixlore.dev> <25709.rc116053266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25709#discussion_r116053651
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
> @@ -36,18 +54,68 @@ rec {
> [...]
> +  postFixup = ''
>      wrapProgram $out/sbin/mount.glusterfs --set PATH "${stdenv.lib.makeBinPath [ coreutils gnused attr gnugrep which]}"
> +
> +    # glusterd invokes `gluster` and other utilities when telling other glusterd nodes to run commands,
> +    # for example for `peer_georep-sshkey` key generation, so `$out/bin` is needed in the PATH.
> +    # It also invokes executable Python scripts in `$out/libexec/glusterfs`, which is why we set up PYTHONPATH accordingly.
> +    # Because the user may invoke `gluster` directly, we also set up the paths for that executable.
> +    wrapProgram $out/bin/glusterd --set PATH "${stdenv.lib.makeBinPath [ openssh ]}:$out/bin" --set PYTHONPATH "$(toPythonPath $out)"

instead of everywhere putting `$(toPythonPath $out):$out/libexec/glusterfs` you may instead do `PYTHONPATH=$(toPythonPath $out):$out/libexec/glusterfs` and reuse that. I think it becomes more readable that way.
