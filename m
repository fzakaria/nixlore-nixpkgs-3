From: "spearman" <spearman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Listing clang before or after clang-tools in buildInputs results in a different clangd version.
Date: Wed, 25 Dec 2019 22:18:58 +0000
Message-ID: <76486.c568934973@nixpkgs.nixlore.dev>
In-Reply-To: <76486@nixpkgs.nixlore.dev>
References: <76486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76486#issuecomment-568934973
X-GitHub-Login: spearman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the latest clang-tools/wrapper does fix the version mismatch (now it is clangd 7.1.0 in both cases), but whether or not clangd can find stdio.h still seems to depend on the order. Here are the logs using vim-lsp:

[`buildInputs = [ clang clang-tools ];`](https://gist.github.com/spearman/2ef5594309bf0ac28849918630a0a93e)

[`buildInputs = [ clang-tools clang ];`](https://gist.github.com/spearman/7e0521b9bce666b824e869bdcc8ab21a)
