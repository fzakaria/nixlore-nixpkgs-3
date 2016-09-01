From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: some packages don't propagate `python` causing "nix-shell -p" to fail
Date: Thu, 01 Sep 2016 15:50:34 +0000
Message-ID: <17679.c244123464@nixpkgs.nixlore.dev>
In-Reply-To: <17679@nixpkgs.nixlore.dev>
References: <17679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17679#issuecomment-244123464
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`propagatedBuildInputs` lead to undeclared, implicit dependencies. For example, if package A depends on B and C, but B has a propagated dependency on C, then A will build fine even if it doesn't declare its dependency on C. That can then lead to unexpected build failures, for example, if B drops its dependency on C, or if A's dependency on B is optional.
