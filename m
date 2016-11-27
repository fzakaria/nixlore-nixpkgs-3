From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 59f6aec0b -> 53d29f9
Date: Sun, 27 Nov 2016 00:33:16 +0000
Message-ID: <20744.rc89680706@nixpkgs.nixlore.dev>
In-Reply-To: <20744.patch.dcc2bfddfe3d@nixpkgs.nixlore.dev>
References: <20744@nixpkgs.nixlore.dev> <20744.patch.dcc2bfddfe3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20744#discussion_r89680706
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/autorandr/default.nix b/pkgs/tools/misc/autorandr/default.nix
> @@ -1,48 +1,36 @@
> [...]
> -      mkdir -p "$out/etc/bash_completion.d"
> -      cp -v bash_completion/autorandr "$out/etc/bash_completion.d"
> -      mkdir -p "$out/bin"
> -      cp -v autorandr auto-disper $out/bin
> +      mkdir -p $out/bin $out/libexec
> +      cp autorandr.py $out/libexec
> +      makeWrapper "${python.interpreter} $out/libexec/autorandr.py" $out/bin/autorandr \
> +        --prefix PYTHONPATH : "$PYTHONPATH"

Looks like a job for `wrapPythonProgramsIn`.
