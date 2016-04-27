From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent module: run in foreground as upstream recommends
Date: Wed, 27 Apr 2016 04:41:15 +0000
Message-ID: <14994.c214968317@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994#issuecomment-214968317
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inferring a daemon's internal state from the existence of files or sockets seems brittle, in general. It seems impossible to get around knowing a fair bit about the daemon the service unit is executing, and this proposal seems to _increase_ the need to know what the daemon is doing under the hood. Being ready upon `fork()` is at least idiomatic, not sure the same can be said about "this file exists". 

For existing `simple` services that are found to not be ready in terms of what dependent units expect, adding `ExecStartPost` to ensure readiness using your proposed helper to avoid boilerplate sounds like a good plan. It's not quite clear to me what is gained by doing so for `forking` services, except in cases where the daemon forks "just because" and can be made not to.

EDIT: I guess, a broader question is how serious we need to be about unit semantics ... for me, it's not _THAT_ important in practice, except in those few cases where it really matters.
