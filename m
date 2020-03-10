From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hobbes: init at latest
Date: Tue, 10 Mar 2020 11:28:02 +0000
Message-ID: <79699.rc390249685@nixpkgs.nixlore.dev>
In-Reply-To: <79699.patch.2ac8f8faebc2@nixpkgs.nixlore.dev>
References: <79699@nixpkgs.nixlore.dev> <79699.patch.2ac8f8faebc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79699#discussion_r390249685
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchFromGitHub, cmake, gcc6, llvm_6, ncurses, python37, readline, zlib }:

Note that `stdenv` is going to be `stdenv` for `gcc9` (on master), so you're passing both `gcc9` and `gcc6` to this derivation. Try removing `gcc6` from this line, and then see my comment about `top-level/all-packages.nix` below.
