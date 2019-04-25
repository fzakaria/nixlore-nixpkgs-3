From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmount: init at 1.0.1
Date: Thu, 25 Apr 2019 11:12:22 +0000
Message-ID: <60204.rc278503497@nixpkgs.nixlore.dev>
In-Reply-To: <60204.patch.08e00e63956d@nixpkgs.nixlore.dev>
References: <60204@nixpkgs.nixlore.dev> <60204.patch.08e00e63956d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60204#discussion_r278503497
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/man/man1
> +    cp ${src}/rmount.man $out/share/man/man1/rmount.1
> +    cp ${src}/rmount.bash $out/bin/rmount
> +    cp ${src}/config.json $out/share/config.json
> +    chmod +x $out/bin/rmount

You can use ```install`` instead of the explicit mkdir, cp, chmod steps.
