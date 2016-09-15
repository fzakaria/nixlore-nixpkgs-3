From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: fix cycle in bin output
Date: Thu, 15 Sep 2016 12:13:43 +0000
Message-ID: <18605.rc78948981@nixpkgs.nixlore.dev>
In-Reply-To: <18605.rc78939196@nixpkgs.nixlore.dev>
References: <18605@nixpkgs.nixlore.dev> <18605.rc78939196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18605#discussion_r78948981
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
> @@ -27,6 +27,11 @@ buildGoPackage rec {
>      cp $src/bin/fzf-tmux $bin/bin
>      mkdir -p $out/share/vim-plugins
>      ln -s $out/share/go/src/github.com/junegunn/fzf $out/share/vim-plugins/${name}

Those changes don't fix this issue:

```
installing
/private/var/folders/8b/9yqqq3ls20g599zjjgqzkybh0000gn/T/nix-build-go1.7-fzf-0.13.5.drv-0/go /private/var/folders/8b/9yqqq3ls20g599zjjgqzkybh0000gn/T/nix-build-go1.7-fzf-0.13.5.drv-0
/private/var/folders/8b/9yqqq3ls20g599zjjgqzkybh0000gn/T/nix-build-go1.7-fzf-0.13.5.drv-0
post-installation fixup
stripping (with flags -S) in /nix/store/amg0wlq6w2r8a00x2mjp6hgnk49qbpd8-go1.7-fzf-0.13.5-bin/bin
strip: can't process non-object and non-archive file: /nix/store/amg0wlq6w2r8a00x2mjp6hgnk49qbpd8-go1.7-fzf-0.13.5-bin/bin/fzf-tmux
patching script interpreter paths in /nix/store/amg0wlq6w2r8a00x2mjp6hgnk49qbpd8-go1.7-fzf-0.13.5-bin
/nix/store/amg0wlq6w2r8a00x2mjp6hgnk49qbpd8-go1.7-fzf-0.13.5-bin/bin/fzf-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6dz86pxbns9fqfsm5zpnnmfm2g576fvr-bash-4.3-p46/bin/bash"
patching script interpreter paths in /nix/store/zcqypkmwcksbpm5adip6ivz7a1jlwhrr-go1.7-fzf-0.13.5
/nix/store/zcqypkmwcksbpm5adip6ivz7a1jlwhrr-go1.7-fzf-0.13.5/share/go/src/github.com/junegunn/fzf/uninstall: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6dz86pxbns9fqfsm5zpnnmfm2g576fvr-bash-4.3-p46/bin/bash"
/nix/store/zcqypkmwcksbpm5adip6ivz7a1jlwhrr-go1.7-fzf-0.13.5/share/go/src/github.com/junegunn/fzf/bin/fzf-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6dz86pxbns9fqfsm5zpnnmfm2g576fvr-bash-4.3-p46/bin/bash"
/nix/store/zcqypkmwcksbpm5adip6ivz7a1jlwhrr-go1.7-fzf-0.13.5/share/go/src/github.com/junegunn/fzf/install: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6dz86pxbns9fqfsm5zpnnmfm2g576fvr-bash-4.3-p46/bin/bash"
cycle detected in the references of ‘/nix/store/amg0wlq6w2r8a00x2mjp6hgnk49qbpd8-go1.7-fzf-0.13.5-bin’
error: build of ‘/nix/store/gzgxhq88nknc1p2jzxl182qhynhcm8j7-go1.7-fzf-0.13.5.drv’ failed
```
