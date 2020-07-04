From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains rider: backend on .Net Core support
Date: Sat, 04 Jul 2020 19:14:10 +0000
Message-ID: <86227.c653801392@nixpkgs.nixlore.dev>
In-Reply-To: <86227@nixpkgs.nixlore.dev>
References: <86227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86227#issuecomment-653801392
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this also on Windows 10 WSL2 + Ubuntu 16.04 + VcXsrv 1.20.8.1 + Nix 2.3.6 and it works.
For people that still get a crash, what's your platform? Maybe try deleting `~/.local/share/JetBrains` ?
Just to be super clear I'm testing this with `nix run -f https://github.com/NixOS/nixpkgs/archive/b90dfdab83c196f479c2eb2209031585e7d961fc.tar.gz jetbrains.rider -c rider`

FWIW I think this should be merged. It has passed all tests and it has fixed the crash at least for _some_ people, whereas without this patch it crashes for _everyone_.
