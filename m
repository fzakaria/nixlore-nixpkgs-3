From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for libcxx and specific clang version
Date: Tue, 25 Oct 2016 14:20:39 +0000
Message-ID: <19834.c256048539@nixpkgs.nixlore.dev>
In-Reply-To: <19834@nixpkgs.nixlore.dev>
References: <19834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19834#issuecomment-256048539
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bzizou not really sure what to suggest other than perhaps comparing what the darwin stdenv is doing differently from the Linux clang one. The darwin one isn't doing anything particularly fancy to build its compiler and boost1.6 works fine with LLVM 3.8 on there. See for example this build on Hydra: http://hydra.nixos.org/build/42510536/nixlog/2/raw

Edit: here's the stdenv that we build stuff with on darwin: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/default.nix#L280-L288
