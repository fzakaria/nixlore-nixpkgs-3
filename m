From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Fri, 23 Nov 2018 17:48:06 +0000
Message-ID: <48423.rc235999736@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc235857431@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc235857431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235999736
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/bees-service-wrapper b/pkgs/tools/filesystems/bees/bees-service-wrapper
> @@ -0,0 +1,215 @@
> [...]
> +usage() {
> +  cat >&2 <<EOF
> +Usage: ${BASH_SOURCE##*/} run|cleanup config-name|fsSpec idxSizeMB=...] [verbosity=...] [workDir=...] [-- daemon-options...]
> +
> +  fsSpec should be in a format recognized by findmnt. Alternately,
> +  "config-name" may refer to a file that exists in ${bees_config_dir:-/etc/bees}
> +  with a .conf extension; if that file does not specify UUID, findmnt will be
> +  used in addition.

How's this?

>  Note that while config files may presently use shell arithmetic, use of this
> functionality is not encouraged going forward: Setting `idxSizeMB=4096` is
> preferred over `DB_SIZE=$((1024*1024*1024*4))` or `DB_SIZE=$(( AL16M * 256 ))`,
> although both of these are presently supported.
