From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix store imports from NixOS modules
Date: Fri, 10 Jan 2020 03:27:37 +0000
Message-ID: <77416.c572856907@nixpkgs.nixlore.dev>
In-Reply-To: <77416@nixpkgs.nixlore.dev>
References: <77416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77416#issuecomment-572856907
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well we could use this slight speedup method still, but we'd need an `builtins.unsafeDiscardStringContext` (which wouldn't be unsafe in this case) and that makes the code even harder to understand than it already was, for very little gain.

We can still do that in the future, but for now I'll merge this PR to fix the issue.
