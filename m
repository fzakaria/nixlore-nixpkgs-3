From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sagemath8.6 inotebook cannot load jmol
Date: Thu, 20 Jun 2019 10:58:56 +0000
Message-ID: <62736.c503981132@nixpkgs.nixlore.dev>
In-Reply-To: <62736@nixpkgs.nixlore.dev>
References: <62736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62736#issuecomment-503981132
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, that is very helpful! I'm backporting the threejs r91 ticket to sage 8.6 (https://github.com/NixOS/nixpkgs/pull/63561, in our latest stable release) and sage 8.7 (https://github.com/NixOS/nixpkgs/pull/63560, our unstable). Seems to be working. While I'm at it I also noticed that the cdn wasn't working properly, so I included a hotfix for that until https://trac.sagemath.org/ticket/26434 is resolved.

So as soon as those two PRs are merged (and built by hydra if you rely on the binary channels) offline and online threejs should work properly.
