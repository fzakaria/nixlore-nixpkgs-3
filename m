From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] buildGoPackage: use installShellFiles, update completions/manpages
Date: Sun, 26 Apr 2020 22:42:28 +0000
Message-ID: <86035.rc415418284@nixpkgs.nixlore.dev>
In-Reply-To: <86035.patch.16df60734a76@nixpkgs.nixlore.dev>
References: <86035@nixpkgs.nixlore.dev> <86035.patch.16df60734a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86035#discussion_r415418284
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
> @@ -33,10 +33,10 @@ let
> [...]
>          postInstall = ''
> -          mkdir -p $bin/share/bash-completion/completions
> -          mkdir -p $bin/share/zsh/site-functions
> -          $bin/bin/kops completion bash > $bin/share/bash-completion/completions/kops
> -          $bin/bin/kops completion zsh > $bin/share/zsh/site-functions/_kops
> +          for shell in bash zsh; do
> +            $bin/bin/kops completion $shell > kops.$shell
> +            installShellFiles kops.$shell

```suggestion
            installShellCompletion kops.$shell
```
