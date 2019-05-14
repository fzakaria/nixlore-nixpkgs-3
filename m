From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 14 May 2019 20:44:07 +0000
Message-ID: <61312.rc283992215@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r283992215
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    do
> +      target=$(readlink "$bin")
> +      rm --verbose "$bin"
> +      makeWrapper "$target" "$bin" \
> +        --prefix PATH : "${lib.strings.makeBinPath [ procps jdk ]}:$out/dsm_dir" \
> +        --set DSM_DIR $out/dsm_dir \
> +        --set-default DSM_CONFIG /dev/null \
> +        --run 'export DSM_LOG=''${DSM_LOG-$HOME}'

what does DSM_LOG do? The "''" also looks like a typo…
