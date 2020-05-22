From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix launch
Date: Fri, 22 May 2020 21:49:25 +0000
Message-ID: <80005.c632921629@nixpkgs.nixlore.dev>
In-Reply-To: <80005@nixpkgs.nixlore.dev>
References: <80005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80005#issuecomment-632921629
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem this PR aims to fix (#79954) seems to have been a result of mixing 19.03 and unstable, as discussed in #84043. However, the problem has gone away with 20.03, and probably never was a direct result of using `v4l`.

If we're pretty sure this is the case, I think we can re-revert this. Probably should be cautious though, and verify this works in a number of different environments. I am still surprised that the only solution requires LD_PRELOAD! I would expect v4l to have some configuration setting to load the compat mode.
