From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rustcBeta: Fix build
Date: Sun, 07 Aug 2016 12:57:04 +0000
Message-ID: <17316.c238081018@nixpkgs.nixlore.dev>
In-Reply-To: <17316@nixpkgs.nixlore.dev>
References: <17316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17316#issuecomment-238081018
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the backtrace stems somewhere from libgit2 and is very strange :/ I'm still trying to track down the original issue. 

As a workaround I'm trying to disable `Security.framework` in `libgit2` on Darwin right now. If that works, I'd like to add this to the PR and merge it to prevent bit-rot.
