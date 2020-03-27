From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Fri, 27 Mar 2020 12:14:42 +0000
Message-ID: <83119.c604967402@nixpkgs.nixlore.dev>
In-Reply-To: <83119@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#issuecomment-604967402
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity I also figured out why it works with vim packages. The implementation uses `lib.unique` on a list of plugins:
https://github.com/NixOS/nixpkgs/blob/4a3f9aced7ff35ff8cd7e021a542121a66396586/pkgs/misc/vim-plugins/vim-utils.nix#L318
To remove duplicates from the list, pairwise comparison is necessary. For comparison you need to evaluate the whole thing, which leads to evaluation of the `throw` expression.
