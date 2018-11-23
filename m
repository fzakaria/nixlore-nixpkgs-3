From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Fri, 23 Nov 2018 17:37:25 +0000
Message-ID: <48423.rc235998392@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc235857431@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc235857431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235998392
X-GitHub-Login: 7c6f434c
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

«might break» is quite a weak statement, though
