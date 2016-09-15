From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: fix cycle in bin output
Date: Thu, 15 Sep 2016 11:47:32 +0000
Message-ID: <18605.rc78945186@nixpkgs.nixlore.dev>
In-Reply-To: <18605.rc78939196@nixpkgs.nixlore.dev>
References: <18605@nixpkgs.nixlore.dev> <18605.rc78939196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18605#discussion_r78945186
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
> @@ -27,6 +27,11 @@ buildGoPackage rec {
>      cp $src/bin/fzf-tmux $bin/bin
>      mkdir -p $out/share/vim-plugins
>      ln -s $out/share/go/src/github.com/junegunn/fzf $out/share/vim-plugins/${name}

The issue here is a cycle between `$out` and `$bin` of the derivation for fzf (possibly an issue with the darwin stdenv). I don't think this will be fixed by those changes.
I'll test to confirm.
