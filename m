From: "Tehnix" <Tehnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arcanist fails to build on macOS because of failing dependency php-7.1.9
Date: Wed, 01 Nov 2017 05:09:49 +0000
Message-ID: <31059.c340979592@nixpkgs.nixlore.dev>
In-Reply-To: <31059@nixpkgs.nixlore.dev>
References: <31059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31059#issuecomment-340979592
X-GitHub-Login: Tehnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler sure!

Phewie, would I be correct that it's a simply matter of adding `lib.optional stdenv.isDarwin CXXFLAGS = "-std=c++11"` somewhere inside https://github.com/NixOS/nixpkgs/blob/f77de6d3dccd21b3a79bc96b4e809ea8c651baa4/pkgs/development/interpreters/php/default.nix#L15?
