From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: fix cycle in bin output
Date: Thu, 15 Sep 2016 11:09:43 +0000
Message-ID: <18605.rc78939196@nixpkgs.nixlore.dev>
In-Reply-To: <18605.patch.0eddd4230678@nixpkgs.nixlore.dev>
References: <18605@nixpkgs.nixlore.dev> <18605.patch.0eddd4230678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18605#discussion_r78939196
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
> @@ -27,6 +27,11 @@ buildGoPackage rec {
>      cp $src/bin/fzf-tmux $bin/bin
>      mkdir -p $out/share/vim-plugins
>      ln -s $out/share/go/src/github.com/junegunn/fzf $out/share/vim-plugins/${name}

I don't think we need it at all after multiple outputs. Other packages can use `fzf` source explicitly like https://github.com/NixOS/nixpkgs/pull/18487/files#diff-5274f44419e19a44108863e49e8265e8L104. Did I miss something?
