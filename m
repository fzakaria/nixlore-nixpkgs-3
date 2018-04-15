From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-oldsessions: init at 0.10
Date: Sun, 15 Apr 2018 10:40:20 +0000
Message-ID: <38787.c381396403@nixpkgs.nixlore.dev>
In-Reply-To: <38787@nixpkgs.nixlore.dev>
References: <38787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38787#issuecomment-381396403
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see why [it would take more effort]

Because failures cause by changes in dependencies would no longer be caught at the PR introducing these changes (or shortly after), but just when somebody builds with the new nixpkgs. That makes it hard to find where the changes were introduced. Fixing all this would probably fall on me.

> Most of the PRs consisting of C libraries were already merged anyway. These profit the most from binary substitution.

`sagelib` itself takes significant time to compile (in the realm of half an hour).

> The more problematic packages seem to be related to sagenb. How important is sagenb for distributing a functional sage environment?

It would at leas need some doctest patching, because `sagenb` is expected by `sagelib`. I'm not sure if it would take more than that. But even just that would need to be maintained on updates and might introduce new uncaught bugs.
