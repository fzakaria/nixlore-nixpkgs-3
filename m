From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atlauncher: 3.4.42.0 -> 3.4.43.1, fix darwin build
Date: Sun, 13 Dec 2026 20:09:02 +0000
Message-ID: <595266.c7679485056@nixpkgs.nixlore.dev>
In-Reply-To: <595266@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266#issuecomment-7679485056
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213200902.GU5o5n1LSCwxH9mgVScTHA430xtC25eHiaNHTz6X9Jk@z>

I ran 3.4.42.0 (master) on Linux, and 3.4.43.0 (this PR) on Linux and macOS, to check if this is platform specific or introduced in the latest update: all of them have that 403 in the logs.

It's unrelated to this PR's changes, the most relevant issue is https://github.com/NixOS/nixpkgs/issues/536972 (and https://github.com/NixOS/nixpkgs/issues/396123 before it).

I'd like to try to fix that, I will investigate further, but it seems the only real fix for the source build is upstream. This PR should be fine as-is, we just hit the same problem on both platforms now. :P

My guess so far is that our reproducible build gets blocked. Upstream builds are not reproducible: a locally built jar with a different hash got through without 403, with the same JDK and flags, only the jar swapped. So the intermittent issue makes sense: when a new update is released, it works until it gets blocked upstream, because every nixpkgs user connects from different IPs using the same unknown hash.

That's my guess after looking into upstream CI and AUR, we would need to contact upstream to have a definitive answer.
Edit: I contacted upstream and proposed a fix, waiting for an answer.
