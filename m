From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: move zsh setopt
Date: Sat, 08 Jun 2019 17:06:26 +0000
Message-ID: <58012.c500141380@nixpkgs.nixlore.dev>
In-Reply-To: <58012@nixpkgs.nixlore.dev>
References: <58012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58012#issuecomment-500141380
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be sufficient to add a `<listitem>` in the `Backward Incompatibilities` section which says that the `setopt` declarations will be evaluated at the end of `zshrc`, so any code in `interactiveShellInit`, `loginShellInit` and `promptInit` may break if it relies on those options being set.

All options can be referenced using `<xref linkend="opt-programs.zsh.optionname" />`.

The changelog can be build by running `nix-build nixos/release.nix -A manual --arg supportedSystems '[ builtins.currentSystem ]'`.

A pretty helpful guide for `docbook` can be found here: https://tdg.docbook.org/tdg/4.5/part2.html
