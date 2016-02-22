From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github PRs: utilize nixpkgs-lint
Date: Mon, 22 Feb 2016 22:21:55 +0000
Message-ID: <11265.c187414909@nixpkgs.nixlore.dev>
In-Reply-To: <11265@nixpkgs.nixlore.dev>
References: <11265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11265#issuecomment-187414909
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not have a solution for finding the packages that have changed. However, I do no think that it is necessary to have this information. My current plan is to modify nixpkgs-lint s.t. it prints information about the position of the problem (path to the file and line number) and then append this information to the PR via a tool like lint-review.

This looks like 

```
pkgs/misc/beep/default.nix:20: Lacks a maintainer
pkgs/misc/beep/default.nix:20: Description contains package name
```

The modification of nixpkgs-lint is nearly done and I will push it in the next ~2 days. I also hope to have enough time to set up lint-review to work with nixpkgs-lint next week.
