From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.tecosaur.latex-utilities: do not set default `texcount` path
Date: Wed, 16 Dec 2026 20:37:39 +0000
Message-ID: <559921.r6379926979@nixpkgs.nixlore.dev>
In-Reply-To: <559921@nixpkgs.nixlore.dev>
References: <559921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559921#pullrequestreview-6379926979
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for opening this PR!

Sorry for the extremely delayed review. Unfortunately this doesn't quite thread the needle in the way that I described in https://github.com/NixOS/nixpkgs/issues/548951#issuecomment-5174691197: it _does_ fix the current issue of this VS Code extension blocking the TeXcount version that's currently on the `PATH`, but it also removes the convenience of providing TeXcount by default when it _isn't_ on the `PATH`. I believe that the wrapper approach from #549025 would work well here to achieve both goals.
