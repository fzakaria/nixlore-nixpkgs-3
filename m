From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: Add autocomplete support for bash and zsh
Date: Tue, 04 Sep 2018 03:58:11 +0000
Message-ID: <46001.rc214781375@nixpkgs.nixlore.dev>
In-Reply-To: <46001.rc214752250@nixpkgs.nixlore.dev>
References: <46001@nixpkgs.nixlore.dev> <46001.rc214752250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46001#discussion_r214781375
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hcloud/default.nix b/pkgs/development/tools/hcloud/default.nix
> @@ -14,6 +14,15 @@ buildGoPackage rec {
> [...]
>  
> +  postInstall = ''
> +    mkdir -p \
> +      $bin/etc/bash_completion.d \
> +      $bin/share/zsh/vendor-completions
> +
> +    $bin/bin/hcloud completion bash > "$bin/etc/bash_completion.d/hcloud"
> +    $bin/bin/hcloud completion zsh > "$bin/share/zsh/vendor-completions/hcloud"

maybe the file needs to be _hcloud ? (that's the pattern I have previously seen).
