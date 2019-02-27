From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] fix buildbot
Date: Wed, 27 Feb 2019 17:17:58 +0000
Message-ID: <56447.c467950608@nixpkgs.nixlore.dev>
In-Reply-To: <56447@nixpkgs.nixlore.dev>
References: <56447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56447#issuecomment-467950608
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda How? This is for 18.09 and I don't see anything relevant in #56200 anyway.

I think we should just upgrade `sqlalchemy_migrate`, rather than creating a new package just for Buildbot. The root cause of the Buildbot test failures is actually a SQLite update (which was backported to 18.09), which broke `sqlalchemy_migrate`. `sqlalchemy_migrate` 0.12.0 contains fixes to make it compatible with the latest version of SQLite. Buildbot's comprehensive tests happened to catch the issue at build time, but any package that uses `sqlalchemy_migrate` 0.11.0 with SQLite is likely to break at runtime.
