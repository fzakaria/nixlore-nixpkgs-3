From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Removed leaveDotGit from fetchgit, since it's broken by design.
Date: Fri, 31 Oct 2014 14:26:31 +0000
Message-ID: <4752.c61267514@nixpkgs.nixlore.dev>
In-Reply-To: <4752@nixpkgs.nixlore.dev>
References: <4752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4752#issuecomment-61267514
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Thanks for bringing this up. I was just playing with leaveDotGit.)

What if we discard all refs not reachable from the given rev and run git gc etc. to re-pack the repo? Wouldn't that make it deterministic?
