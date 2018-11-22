From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Thu, 22 Nov 2018 18:43:57 +0000
Message-ID: <48423.rc235803263@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc235625709@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc235625709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235803263
X-GitHub-Login: 7c6f434c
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

Maybe upstream did document the ACE…  Hopefully not.

I am ready to review a script to source the config inside `nsjail`, although it would indeed be nicer not to need such things.
