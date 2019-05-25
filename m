From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Sat, 25 May 2019 19:56:52 +0000
Message-ID: <61312.rc287573549@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc283992215@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc283992215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r287573549
X-GitHub-Login: charles-dyfis-net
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

@flokli `''${...}` ensures that the `${...}` is passed to bash, not interpreted by nix. It's thus necessary for any kind of parameter expansion that can't be done in shell without curly brackets, including the expansion-with-default-on-unset PE done here (used to default to `$HOME` should there be no `DSM_LOG` variable).

(Edit: Oh, I see this was already discussed elsewhere, in a thread not attached to the per-line comment).
