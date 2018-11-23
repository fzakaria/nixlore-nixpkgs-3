From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Fri, 23 Nov 2018 15:49:18 +0000
Message-ID: <48423.rc235977750@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc235857431@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc235857431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235977750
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

Hmm. Assuming this wrapper doesn't stay part of NixOS, plausibility of that future change is really up to bees upstream (discussion of upstreaming this is ongoing in Zygo/bees#80). I'm not sure I want to be making roadmap assertions about their project.
