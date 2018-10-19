From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding Clang to the buildInputs breaks G++/GCC linkage step
Date: Fri, 19 Oct 2018 13:02:42 +0000
Message-ID: <29877.c431355665@nixpkgs.nixlore.dev>
In-Reply-To: <29877@nixpkgs.nixlore.dev>
References: <29877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29877#issuecomment-431355665
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had this same problem, and I solved it in my [toolbench](https://github.com/siriobalmelli/toolbench).

1. `gcc` and `clang` coexisting peacefully: <https://github.com/siriobalmelli/toolbench/blob/master/default.nix>

1. YCM working using a custom [.ycm_extra_config.py](https://github.com/siriobalmelli/toolbench/blob/master/vim/ycm_extra_conf.py) ... documented [here](https://github.com/siriobalmelli/toolbench#a-note-on-youcompleteme-nix-and-wrappers)

1. I use this toolchain e.g. to hack on my library [nonlibc](https://github.com/siriobalmelli/nonlibc)
