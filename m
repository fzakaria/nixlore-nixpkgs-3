From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Make GHC work on armv7l-linux
Date: Sat, 06 Jan 2018 20:32:11 +0000
Message-ID: <33405.c355774155@nixpkgs.nixlore.dev>
In-Reply-To: <33405@nixpkgs.nixlore.dev>
References: <33405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33405#issuecomment-355774155
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an update on the status of this PR:

I am able to build `ghc-8.0.2` now on `armv7l-linux` on Nixpkgs `master` with these changes. However, the `ghc-8.2.2` build reliably segfaults at the same stage of the build (3 times in a row). Here is the tail of the log from my personal Hydra: https://gist.github.com/dhess/97e177541f1c047905919042f8fad075 All 3 builds broke at the same point and approximately the same time in the build (5 hours).

As it's a segfault, I assume the compile is running out of memory. Before this last attempt, I bumped the swap on my Jetson TK1 up to 2GB (so 4GB total including RAM), but that did not help. I will now try to reduce the number of concurrent jobs to 2, which will slow things down quite a bit but will hopefully address this issue and get the build to finish.

In any case, I think these changes are ready to merge -- they do not affect other platforms and are sufficient to get `ghc-8.0.2` building on `armv7l-linux`, in any case. More work may yet need to be done to make the `ghc-8.2.2` build reliable, but I don't believe that any of the commits here will be affected by such changes; if it does turn out to be memory pressure issue, then likely the number of concurrent jobs will have to be limited during the `ghc-8.2.2` build.

The main thing is that I would like to get these changes committed before more of the cross-compile stuff hits `master`, so that I don't have to maintain these fixes across multiple upstream commits.

@peti can you please have a look?
