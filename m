From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: Install npm manpages
Date: Sun, 24 Feb 2019 00:44:00 +0000
Message-ID: <56226.rc259598713@nixpkgs.nixlore.dev>
In-Reply-To: <56226.patch.2fff57a416f7@nixpkgs.nixlore.dev>
References: <56226@nixpkgs.nixlore.dev> <56226.patch.2fff57a416f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56226#discussion_r259598713
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -97,6 +97,12 @@ in
>        ${optionalString enableNpm ''
>          mkdir -p $out/share/bash-completion/completions/
>          $out/bin/npm completion > $out/share/bash-completion/completions/npm
> +        for dir in "$out/lib/node_modules/npm/man/"*; do

You might be able to just do ```mkdir -p $out/share/ && ln -s $out/lib/node_modules/npm/man $out/share/man```
