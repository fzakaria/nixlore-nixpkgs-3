From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 3.6 build fails during configuration when using gcc 5.1 stdenv
Date: Fri, 08 May 2015 12:40:11 +0000
Message-ID: <7737.c100221191@nixpkgs.nixlore.dev>
In-Reply-To: <7737@nixpkgs.nixlore.dev>
References: <7737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7737#issuecomment-100221191
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master, `nix-build -E 'let pkgs = import ./. {}; in pkgs.llvmPackages.clang-unwrapped.override { stdenv = pkgs.overrideCC pkgs.stdenv pkgs.gcc5;  }'` gets past the cmake/configure stage just fine (and then fails linking later, presumably because llvm is on the old ABI, so I'm going to try overriding that too)
