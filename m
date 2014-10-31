From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Removed leaveDotGit from fetchgit, since it's broken by design.
Date: Fri, 31 Oct 2014 15:10:27 +0000
Message-ID: <4752.c61274535@nixpkgs.nixlore.dev>
In-Reply-To: <4752@nixpkgs.nixlore.dev>
References: <4752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4752#issuecomment-61274535
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: I understand that. However, I think (hope) that such changes happen relatively seldom, and the benefit of having working "git describe" in the build would outweigh that issue.

Anyway, I'm not against removing leaveDotGit now, as it is broken, but I hope you (and the community) are not against re-adding it if the only remaining determinism issue would be git changing its data format. (In that case, determinism could also be ensured by fixing the git version used in fetchgit. If you really want it...)
