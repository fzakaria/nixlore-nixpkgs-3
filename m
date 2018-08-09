From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: patch wrong st-0.7 terminfo
Date: Thu, 09 Aug 2018 20:59:12 +0000
Message-ID: <44811.c411895072@nixpkgs.nixlore.dev>
In-Reply-To: <44811@nixpkgs.nixlore.dev>
References: <44811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44811#issuecomment-411895072
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Regarding the fixed terminfo that ships with st. That doesn't change anything for me, as tmux only reads the terminfo database from ncurses-6.1. I did some `strace -f -ff -o tmux.strace tmux` inside st, starting neovim which leads to an immediate crash for me (with nixpkg-unstable on debian8). Afterwards inspecting the straces, I see that it sometimes reads the terminfo database of ncurses 6.1 in `~/.nix-profile` and sometimes directly in the nix store, but never the fixed terminfo from st.
