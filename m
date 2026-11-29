From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildEnv: enable strictDeps
Date: Sun, 29 Nov 2026 23:32:52 +0000
Message-ID: <555734.c7264542446@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#issuecomment-7264542446
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129233252.dmuSaa0BlS6RXC_KsH-X4s6yBrA4tPNaJOuUG96ipzk@z>

> I haven't taken a look at all the usages in particular, but I expect an incremental approach would work well. I built myself some tooling and process for my structuredAttrs-by-default work, which I guess would work here too. Basic idea is to use some tooling to identify instances that are staging size and change them individually to reduce the amount of rebuilds (starting with stdenv), then throw some tooling at the rest to find any breakages/changes in bulk. When they are fixed, enable by default and remove the then unnecessary manual switches. I expect buildEnv to be relatively nice for this based on basically no rebuild time for the staging time so long you don't build the reverse closure and grep only showing ~300 direct instances.
> 
> I'd be happy to run my stuff against this some time next week if you want.

Yeah, I have some tooling as well, but it's not so well-suited to this case, and I'm working on some other `structuredAttrs`/`strictDeps` stuff as well so I was also hoping to find an argument why this should all Just Work (TM) without actually building a lot. If you can test some stuff that would be great.

Rebased to strip out explicit `strictDeps` (including the one added by me recently to migrate Python's specialized `buildEnv`).
