From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: 0.5.1 -> 0.6.1
Date: Fri, 13 Dec 2019 02:05:58 +0000
Message-ID: <75582.rc357457533@nixpkgs.nixlore.dev>
In-Reply-To: <75582.patch.ec3435244e03@nixpkgs.nixlore.dev>
References: <75582@nixpkgs.nixlore.dev> <75582.patch.ec3435244e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75582#discussion_r357457533
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kind/default.nix b/pkgs/development/tools/kind/default.nix
> @@ -4,19 +4,27 @@ with stdenv.lib;
> [...]
>  
>    goDeps = ./deps.nix;
>    goPackagePath = "sigs.k8s.io/kind";
>    subPackages = [ "." ];
>  
> +  postInstall = ''
> +    mkdir -p $bin/share/bash-completion/completions
> +    $bin/bin/kind completion bash > $bin/share/bash-completion/completions/kind

there's helpers for doing this:
```
  nativeBuildInputs = [ installShellFiles ];
  postInstall = ''
    $bin/bin/kind completion bash > kind.bash
    $bin/bin/kind completion zsh > kind.zsh

    installShellCompletion kind.{bash,zsh}
  '';
```

```
$ tree ./result-bin/share/
./result-bin/share/
├── bash-completion
│   └── completions
│       └── kind.bash
└── zsh
    └── site-functions
        └── _kind

4 directories, 2 files
```
