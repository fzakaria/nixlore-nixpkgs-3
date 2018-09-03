From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: Add autocomplete support for bash and zsh
Date: Mon, 03 Sep 2018 20:20:29 +0000
Message-ID: <46001.rc214752250@nixpkgs.nixlore.dev>
In-Reply-To: <46001.patch.d23c357f1c02@nixpkgs.nixlore.dev>
References: <46001@nixpkgs.nixlore.dev> <46001.patch.d23c357f1c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46001#discussion_r214752250
X-GitHub-Login: Mic92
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

Did not work for me with zsh, I had to use
```
source <(hcloud completion zsh)
```
instead.

Also this variant did not work for me: https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/hcloud#n49
