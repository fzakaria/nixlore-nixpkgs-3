From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Tue, 20 Nov 2018 17:06:31 +0000
Message-ID: <48423.rc235090457@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235090457
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/bees-service-wrapper b/pkgs/tools/filesystems/bees/bees-service-wrapper
> @@ -0,0 +1,108 @@
> [...]
> +    [[ -s $f ]] && source "$f"
> +  done
> +  : bees_work_dir="${bees_work_dir:=.beeshome}"
> +  : bees_run_dir="${bees_run_dir:=/run/bees}"
> +  : bees_mnt_dir="${bees_mnt_dir:=$bees_run_dir/mnt/$uuid}"
> +  : bees_home="${bees_home:=$bees_mnt_dir/$bees_work_dir}"
> +  : bees_verbosity="${bees_verbosity:-6}"
> +  : bees_db_size_mb="${bees_db_size_mb:=1024}"

If you assign it to the same variable anyway, why use `:=`? I think more people are confident in what `:-` does.
