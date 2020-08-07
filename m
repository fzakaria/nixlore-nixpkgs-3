From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Fri, 07 Aug 2020 17:33:14 +0000
Message-ID: <48740.rc467176308@nixpkgs.nixlore.dev>
In-Reply-To: <48740.patch.c1caf509a9cd@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.patch.c1caf509a9cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467176308
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -60,6 +60,42 @@ let
> [...]
> +          export PATH="${pkgs.lib.makeBinPath buildInputs}:$PATH"
> +
> +          # the cli flags are taken from package.json
> +          exec ${nodejs}/bin/node --max_old_space_size=512 lib/server.js
> +        '';
> +      in
> +      ''
> +        cp ${wrapperScript} $out/bin/mirakurun

You can use `makeWrapper` instead, it supports `--run` to run a `cd` command beforehand, `--prefix` for adding to `PATH` and `--add-flags` for adding flags. Can also use `$out` directly then without having to substitute it
