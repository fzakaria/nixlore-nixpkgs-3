From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I think fetchgit is broken
Date: Sun, 06 Dec 2015 12:26:06 +0000
Message-ID: <11496.c162310129@nixpkgs.nixlore.dev>
In-Reply-To: <11496@nixpkgs.nixlore.dev>
References: <11496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11496#issuecomment-162310129
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is broken for me as well. I am building NixOS on top of the current master. For me it fails for gnulib with:
`/nix/store/33k6qnz10brkf66lr6yav6bcl4bhy5z0-bash-4.3-p42/bin/bash: /nix/store/33k6qnz10brkf66lr6yav6bcl4bhy5z0-bash-4.3-p42/bin/bash: cannot execute binary file`

I guess that it uses `/nix/*/bash /nix/*/bash` as shell for calling `nix-prefetch-git`. I think this happens because as soon as you make the value of `fetcher` a string it will be executed with bash. The command does call bash itself so bash tries to call bash.
