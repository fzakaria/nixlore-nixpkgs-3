From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgis doesn't build
Date: Wed, 11 May 2016 06:45:07 +0000
Message-ID: <15236.c218375727@nixpkgs.nixlore.dev>
In-Reply-To: <15236@nixpkgs.nixlore.dev>
References: <15236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15236#issuecomment-218375727
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thall unfortunately I don't have a fix. The key is finding a way to make compilation move the makefiles for pgxs outside of `lib` since lib can't depend on `out` paths. I guess an awful "fix" would be to generate a single output and make all `postgresql.lib` dependencies into `postgresql`, but that's not a route I'd like.

I don't have much time to put in this now, a few things that could be investigated are:
- Why was the previous version generating appropriate pgxs paths in `pg_config`. The problem is that when pg_config gets called it needs to point to `out` not `lib`, but the code seems to hardcode `lib`.
- Can we patch `pg_config` to do the right thing? It's a very simple executable, but the build chain is complex
