From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Install shell completions for beets, borg, exa, youtube-dl
Date: Sun, 13 May 2018 20:40:15 +0000
Message-ID: <40457.rc187812746@nixpkgs.nixlore.dev>
In-Reply-To: <40457.patch.bb07e8903d25@nixpkgs.nixlore.dev>
References: <40457@nixpkgs.nixlore.dev> <40457.patch.bb07e8903d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40457#discussion_r187812746
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borg/default.nix b/pkgs/tools/backup/borg/default.nix
> @@ -44,11 +44,20 @@ python3Packages.buildPythonApplication rec {
> [...]
>      mkdir -p $out/share/man
>      cp -R docs/_build/man $out/share/man/man1
> +
> +    mkdir -p $out/share/bash-completion/completions
> +    cp scripts/shell_completions/bash/borg $out/share/bash-completion/completions/
> +
> +    mkdir -p $out/share/fish/completions
> +    cp scripts/shell_completions/fish/borg.fish $out/share/fish/completions/

I think this should be `$out/share/fish/vendor_completions.d`, same below.
