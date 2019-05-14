From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 14 May 2019 20:36:38 +0000
Message-ID: <61312.rc283989252@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r283989252
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +  #   is occasionally looking for the `ps` binary.
> +  #   `dsmj` wants the `java` binary,
> +  #   we remove `dsmj` if `jdk` isn't provided.
> +  #   $DSM_CONFIG and $DSM_LOG should be overridable by the user.
> +  preFixup = ''
> +    # Symlinks to dms.sys outside of the package:
> +    ln --verbose --symbolic --no-target-directory \
> +      "/etc/${etcDir}/cli.dsm.sys" $out/dsm_dir/dsm.sys

I'm not sure if I like this passing around of `etcDir` too much - I guess we can just create symlinks to `/etc/tsm-client` and use that in the module consistently - no need to make the location overridable.
