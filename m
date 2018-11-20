From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Tue, 20 Nov 2018 18:12:14 +0000
Message-ID: <48423.rc235113588@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc235100814@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc235100814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r235113588
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/bees-service-wrapper b/pkgs/tools/filesystems/bees/bees-service-wrapper
> @@ -0,0 +1,108 @@
> [...]
> +}
> +
> +do_run() {
> +  local db old_db_size
> +
> +  do_setup "$@"
> +  mkdir -p -- "$bees_mnt_dir" || exit
> +  mountpoint -q "$bees_mnt_dir" || mount -osubvolid=5 -- "$blockdev" "$bees_mnt_dir" || exit

Yes, 5 is special -- it refers to the btrfs root subvolume. Agreed that a comment is appropriate.
