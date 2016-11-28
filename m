From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld-wrapper.sh complaints about impure path when /nix is a symlink
Date: Mon, 28 Nov 2016 09:24:42 +0000
Message-ID: <16298.c263221798@nixpkgs.nixlore.dev>
In-Reply-To: <16298@nixpkgs.nixlore.dev>
References: <16298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16298#issuecomment-263221798
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that exporting 
`export NIX_STORE=$(realpath /nix/store)`
could help here. It however starts a local build instead of fetching from the binary cache...
