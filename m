From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Tue, 20 Nov 2018 17:08:04 +0000
Message-ID: <48423.rc235091083@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235091083
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/bees-service-wrapper b/pkgs/tools/filesystems/bees/bees-service-wrapper
> @@ -0,0 +1,108 @@
> [...]
> +    case $key in
> +      workDir) bees_work_dir=${options_src[$key]} ;;
> +      verbosity) bees_verbosity=${options_src[$key]}  ;;
> +      idxSizeMB) bees_db_size_mb=${options_src[$key]} ;;
> +    esac
> +  done
> +
> +  : bees_config_dir="${bees_config_dir:=/etc/bees}"

Does dropping `:` and replacing `:=` with `:-` change the effect of this line?
