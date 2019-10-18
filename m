From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: fix cross compilation
Date: Fri, 18 Oct 2019 10:15:26 +0000
Message-ID: <51268.c543653504@nixpkgs.nixlore.dev>
In-Reply-To: <51268@nixpkgs.nixlore.dev>
References: <51268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51268#issuecomment-543653504
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, the cross-compilation of texinfoInteractive fails
`$ nix build --arg crossSystem '{ system = "aarch64-linux"; }' -f http://github.com/nixos/nixpkgs/archive/master.tar.gz texinfoInteractive`
`
[...]
../tools/info/makedoc ./session.c ./echo-area.c ./infodoc.c ./m-x.c ./indices.c ./nodemenu.c ./footnotes.c ./variables.c
  /nix/store/v2x1ks46fq3yn8c94qfv38wrvmr5xn5r-bash-4.4-p23/bin/bash: ../tools/info/makedoc: No such file or directory
`

With this patch (merged into master) it is OK via `nix build --arg crossSystem '{ system = "aarch64-linux"; }' texinfoInteractive`.
