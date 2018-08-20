From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: wrap bindgen to find header files in a nix-shell
Date: Mon, 20 Aug 2018 19:09:58 +0000
Message-ID: <45330.c414429005@nixpkgs.nixlore.dev>
In-Reply-To: <45330@nixpkgs.nixlore.dev>
References: <45330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45330#issuecomment-414429005
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally, the injected arguments to clang should be added immediately after the --

I agree, but this is beyond my bash skills. Anyway, we only add `-isystem` arguments when the user should only use `-I` so they commute most of the time (as far as the "headers only" usage of bindgen is concerned)

> I'm also not sure it's correct to be parsing for -x c++ both before and after the --

`-x` is not a valid bindgen option so this is fine. This helps keep the wrapper short and simple.

> (libclang.so no longer exists, apparently?) 

its was moved from clang-unwrapped.lib to libclang.lib.

I can solve the parsing of `-x` before `--` this week if you wish so, but please tell me if you want to keep the second commit before. This would make the git manipulations easier :)
