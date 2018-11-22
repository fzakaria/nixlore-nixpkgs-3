From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Thu, 22 Nov 2018 15:44:33 +0000
Message-ID: <48423.rc235767781@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc235625709@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc235625709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235767781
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

I'm actually more tempted to go the other way 'round and stop using globals. That would mean no longer `source`ing the configuration files, so I'll need to look back at the historical examples and documentation from the bees project; if they only documented `key=value` files, directly loading those keys into the `options` associative array stops them from modifying environment variables with side effects.
