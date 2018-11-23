From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Fri, 23 Nov 2018 15:38:15 +0000
Message-ID: <48423.rc235975081@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc235857697@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc235857697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235975081
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/bees-service-wrapper b/pkgs/tools/filesystems/bees/bees-service-wrapper
> @@ -0,0 +1,215 @@
> [...]
> +  [WORK_DIR]=runDir
> +  [DB_SIZE]=idxSize
> +)
> +
> +# legacy bees config files can be arbitrary shell scripts, so we need to actually evaluate them
> +sandboxedConfigFileEval() {
> +  bash_exe=$(type -P bash) || exit
> +  PATH=/ ENV='' BASH_ENV='' AL128K="$((128*1024))" AL16M="$((16*1024*1024))" "$bash_exe" -r ${bees_debug+-x} \

Good point. I'm tempted to use `/homeless-shelter`, unless you have a better suggestion.
