From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.6.1 -> 3.6.3
Date: Fri, 13 Mar 2020 07:09:33 +0000
Message-ID: <82377.c598582659@nixpkgs.nixlore.dev>
In-Reply-To: <82377@nixpkgs.nixlore.dev>
References: <82377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82377#issuecomment-598582659
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, libsass 3.6.2 included a large set of code changes, and the CVE patch for 3.6.3 doesn't apply cleanly to 3.6.1. The patch fix is non-obvious (entire new files + refactorings happened in 3.6.2), so to fix based on 3.6.1 we would have to write a custom patch just for nixpkgs, and hope we got it right.

Writing a custom CVE patch makes me more nervous than the risks associated with upgrading to 3.6.3, given that the known regressions in Nix should be fixed. @alyssais wdyt? How should we proceed?
