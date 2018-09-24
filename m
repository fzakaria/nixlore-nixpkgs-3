From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim plugins: fix for multiple clang outputs, use clang 6.0
Date: Mon, 24 Sep 2018 17:56:10 +0000
Message-ID: <47171.rc219930797@nixpkgs.nixlore.dev>
In-Reply-To: <47171.rc219699757@nixpkgs.nixlore.dev>
References: <47171@nixpkgs.nixlore.dev> <47171.rc219699757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47171#discussion_r219930797
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/clang_complete b/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/clang_complete
> @@ -7,5 +7,8 @@
>      # $ eval echo $(nix-instantiate --eval --expr 'with (import <nixpkgs>) {}; clang.default_cxx_stdlib_compile')
>      preFixup = ''
>        substituteInPlace "$out"/share/vim-plugins/clang_complete/plugin/clang_complete.vim \

Thank you, I wasn't sure whether `addiotional-nix-code` was going to be required or not. I've updated the PR not to include those changes.
