From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Thu, 21 May 2020 16:41:55 +0000
Message-ID: <88093.rc428775300@nixpkgs.nixlore.dev>
In-Reply-To: <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r428775300
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/swapspace/default.nix b/pkgs/os-specific/linux/swapspace/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      -e 's@"/sbin/swapoff"@"${utillinux}/bin/swapoff"@' \
> +      -e 's@"btrfs"@"${btrfs-progs}/bin/btrfs"@' \
> +      -i src/support.c src/swaps.c
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ autoconf automake ];

these are `nativeBuildInputs`.
