From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Wed, 07 Nov 2018 21:36:14 +0000
Message-ID: <45960.c436785935@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-436785935
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anybody was on the edge of their seat because of the transient sage failure: [Turns out](https://groups.google.com/forum/#!topic/sage-packaging/sOOXGZlEeRA) it was caused by some numpy issue with high cpu count. Since I'm still seeing the issue in master, its probably still there in release-18.09 too. I've opened a PR (https://github.com/NixOS/nixpkgs/pull/49888) to cherry-pick the fix to numpy in release-18.09. For master it should be good enough to wait for the next numpy upgrade.
