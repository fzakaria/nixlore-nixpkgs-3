From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 11 Jun 2019 16:58:26 +0000
Message-ID: <61312.rc292561434@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc291498848@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc291498848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r292561434
X-GitHub-Login: Yarny0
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

Please see my general comment.
