From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 11 Jun 2019 16:58:14 +0000
Message-ID: <61312.rc292561349@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc291498478@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc291498478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r292561349
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  #   `dsmj` wants the `java` binary,
> +  #   we remove `dsmj` if `jdk` isn't provided.
> +  preFixup = ''
> +    # Symlinks to dms.sys outside of the package:
> +    ln --verbose --symbolic --no-target-directory \
> +      "/etc/tsm-client/cli.dsm.sys" $out/dsm_dir/dsm.sys
> +    ln --verbose --symbolic --no-target-directory \
> +      "/etc/tsm-client/api.dsm.sys" $out/dsmi_dir/dsm.sys

> This implies that all external binaries that use TSM via its libraries must also set environment variables appropriately. Maybe, add a note about this at the top of this derivation.

There is a comment about the client system-options file `dsm.sys` at the top of the derivation. I extended the comment to hint on `DSMI_DIR` and possible further environment variables.
