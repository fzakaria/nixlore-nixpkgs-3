From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Thu, 22 Nov 2018 16:00:37 +0000
Message-ID: <48423.rc235772656@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc235625709@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc235625709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235772656
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/bees-service-wrapper b/pkgs/tools/filesystems/bees/bees-service-wrapper
> @@ -0,0 +1,206 @@
> [...]
> +declare -a args=( "$1" ); shift  # pass first argument (config-name|fs-spec) through literally
> +
> +# parse other arguments as key=value pairs, or pass them through literally if they do not match that form.
> +# similarly, any option after "--" will be passed through literally.
> +declare -A options=( )
> +for piece; do
> +  if [[ $piece = *=* ]]; then
> +    options[${piece%%=*}]=${piece#*=}

A bit of context: I work in security-sensitive space where we want to prevent administrators who are authorized to make a limited set of changes (or even who can pull disks and rewrite any contents on a filesystem not flagged read-only and backed by a block device with dm_verity signatures) from being able to perform arbitrary command injection. The hackery I used earlier felt wrong when I wrote it, and it still feels wrong now -- if I don't want services I use in that context to have undocumented arbitrary-code-execution opportunities in their configuration, I shouldn't be responsible for them elsewhere.
