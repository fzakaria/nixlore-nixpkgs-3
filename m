From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackagesNg: remove old, overlapping emacs package declarations
Date: Fri, 04 Mar 2016 15:12:56 +0000
Message-ID: <13376.c192316884@nixpkgs.nixlore.dev>
In-Reply-To: <13376@nixpkgs.nixlore.dev>
References: <13376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13376#issuecomment-192316884
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resolved this with a simple reordering of repositories, such that the generated repositories take precedence:

`hand-rolled` < `melpa` < `elpa` < `melpa-stable`
instead of
`melpa` < `elpa` < `melpa-stable` < `hand-rolled`

https://github.com/bendlas/nixpkgs/commit/c4f657a469fbd92aab3dd4a5602618a8443faf13

It seems to work out, and FWIW, I think this would make for a good transition.

**EDIT** to clarify, what I "resolved" was an outdated package version, that I saw pulled into my emacs packages (magit 2.3), despite just having updated elpa and melpa. BTW Thanks! @ttuegel for the ng emacs packages, I'll have to buy you a beer sometime.
