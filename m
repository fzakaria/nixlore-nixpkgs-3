From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: add criu to path and bash completions, lxc: fix bash completions
Date: Fri, 12 Jul 2019 09:33:38 +0000
Message-ID: <64532.rc302905088@nixpkgs.nixlore.dev>
In-Reply-To: <64532.patch.e5b473afe998@nixpkgs.nixlore.dev>
References: <64532@nixpkgs.nixlore.dev> <64532.patch.e5b473afe998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64532#discussion_r302905088
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
> @@ -67,6 +67,17 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    completions=(
> +      lxc-attach lxc-cgroup lxc-console lxc-destroy lxc-device lxc-execute
> +      lxc-freeze lxc-info lxc-monitor lxc-snapshot lxc-stop lxc-unfreeze
> +    )
> +    pushd $out/share/bash-completion/completions/
> +      mv lxc lxc-start
> +      for completion in ''${ompletions[@]}; do

```suggestion
      for completion in ''${completions[@]}; do
```
