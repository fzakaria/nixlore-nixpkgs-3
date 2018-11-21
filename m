From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Wed, 21 Nov 2018 22:53:36 +0000
Message-ID: <48423.rc235560507@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc235539114@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc235539114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235560507
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/bees-service-wrapper b/pkgs/tools/filesystems/bees/bees-service-wrapper
> @@ -0,0 +1,196 @@
> [...]
> +# Thus, for using bees from NixOS, we have our own wrapper, which supports not
> +# just UUID but any specification permitted by findmnt
> +
> +[[ $bees_debug ]] && { PS4=':${BASH_SOURCE##*/}:$LINENO+'; set -x; }
> +
> +usage() {
> +  cat >&2 <<EOF
> +Usage: ${BASH_SOURCE##*/} run|cleanup config-name|fs-spec [idxSizeMB=...] [verbosity=...] [workDir=...] [-- options...]

Changed the name to `daemon-options`, and also added some more explanatory text later in the heredoc.
