From: "sephalon" <sephalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to enable syntax highlighting as non-root user
Date: Sat, 25 Jun 2016 07:54:55 +0000
Message-ID: <15805.c228521166@nixpkgs.nixlore.dev>
In-Reply-To: <15805@nixpkgs.nixlore.dev>
References: <15805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15805#issuecomment-228521166
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I also realized that this has something to do with length as the bug only occurs when I run neovim in a GNOME session. On my system, the maximum length of `XDG_DATA_DIRS` is 3433 chars though.

Since setting a arbitrary long `runtimepath` in the `init.vim` does not exhibit the same problem, the bug is probably somehow related to parsing`XDG_DATA_DIRS`. I guess we have to open an issue at upstream.
