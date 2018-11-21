From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Wed, 21 Nov 2018 21:08:45 +0000
Message-ID: <48423.rc235539114@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235539114
X-GitHub-Login: 7c6f434c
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

Maybe it is a good idea to say explicitly that `options` are the daemon options (implying they are ignored by the script)?
