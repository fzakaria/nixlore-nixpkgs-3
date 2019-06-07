From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Fri, 07 Jun 2019 08:33:36 +0000
Message-ID: <61312.rc291498848@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r291498848
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    ${lib.strings.optionalString (jdk==null) "rm --verbose $out/bin/dsmj"}
> +    for bin in $out/bin/*
> +    do
> +      target=$(readlink "$bin")
> +      rm --verbose "$bin"
> +      makeWrapper "$target" "$bin" \
> +        --prefix PATH : "${lib.strings.makeBinPath [ procps jdk ]}:$out/dsm_dir" \
> +        --set DSM_DIR $out/dsm_dir

Remove wrapper, here. This will be done in nixos module.
