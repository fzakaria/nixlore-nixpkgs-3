From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Mon, 11 Sep 2017 11:33:36 +0000
Message-ID: <27923.c328502283@nixpkgs.nixlore.dev>
In-Reply-To: <27923@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#issuecomment-328502283
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Offtopic. But seems to be an appropriate place to ask this.

This constant lack of resources on hydra seems strange to me. It takes
<12 hours to rebuild every single package I use (and I use a lot) on a
4-core i5 with 32G of RAM (I build everything on tmpfs, makes a lot of
difference). When building on my little distributed cluster (16 cores)
its basically a matter of waiting for gcc to build, and then for webkit
and firefox to finish.

I do not rebuild every single commit, of course, but still.

What hardware official hydra runs on today?

Why can't hydra use distcc to speed up heavy builds?

Why can't it impurely cheat a little with ccache if it really wants to
build every single commit?

(Also, I think it would really help for nix to look at load averages of
the machines in the cluster, not just span `n` builders that do `make -j
n` when `enableParallelBuilding` is on. But that's offtopic.)
