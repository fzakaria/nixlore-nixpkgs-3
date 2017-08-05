From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flockit: init at 2012-08-11
Date: Sat, 05 Aug 2017 14:22:14 +0000
Message-ID: <27902.rc131522831@nixpkgs.nixlore.dev>
In-Reply-To: <27902.patch.872d8fc5c9f4@nixpkgs.nixlore.dev>
References: <27902@nixpkgs.nixlore.dev> <27902.patch.872d8fc5c9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27902#discussion_r131522831
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/flockit/default.nix b/pkgs/tools/backup/flockit/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/lib $out/bin
> +    cp ./libflockit.so $out/lib
> +
> +    (cat <<EOI
> +    #!${bash}/bin/bash

`sh` won't do?
