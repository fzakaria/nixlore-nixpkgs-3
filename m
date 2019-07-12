From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: add criu to path and bash completions, lxc: fix bash completions
Date: Fri, 12 Jul 2019 02:15:36 +0000
Message-ID: <64532.rc302805111@nixpkgs.nixlore.dev>
In-Reply-To: <64532.patch.e5b473afe998@nixpkgs.nixlore.dev>
References: <64532@nixpkgs.nixlore.dev> <64532.patch.e5b473afe998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64532#discussion_r302805111
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
> @@ -67,6 +67,22 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      wrapPythonPrograms
> +

I'm not sure why this is needed to fix bash completions, but it's a bit procedural for my likes.

Think you can refactor like this

```bash
linked_completions=(
  lxc-attach lxc-cgroup lxc-console lxc-destroy lxc-device lxc-execute
  lxc-freeze lxc-info lxc-monitor lxc-snapshot lxc-stop lxc-unfreeze
)

(
  cd $out/share/bash-completion/completions

  mv lxc lxc-start
  
  for completion in ''${linked_completions[@]}; do
    ln -sfn lxc-start $completion
  done
)

```
