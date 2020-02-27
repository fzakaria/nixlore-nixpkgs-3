From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] sage: 8.9 -> 9.0, switch to python3
Date: Thu, 27 Feb 2020 00:30:16 +0000
Message-ID: <70474.c591714839@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474#issuecomment-591714839
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Always good to see that somebody is interested in this :) The issue here is that upstream sage [insists](https://groups.google.com/forum/#!topic/sage-devel/vYlbnAwKATM) on maintaining python2 support for 9.0. As a result, they're stuck on outdated dependency versions and some work is needed to make it work with our newer (python3) versions.

The main culprit that was blocking me is sphinx: https://trac.sagemath.org/ticket/28856

Since I don't have too much time to devote to this right now and I don't agree with upstream sage's decision, I didn't continue working on it for now. So this is blocked until somebody picks it up, I find time and motivation or sage 9.1 is released and drops python2 support.
