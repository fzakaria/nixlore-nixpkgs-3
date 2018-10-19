From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: enable optimizations
Date: Fri, 19 Oct 2018 18:24:07 +0000
Message-ID: <43442.c431454498@nixpkgs.nixlore.dev>
In-Reply-To: <43442@nixpkgs.nixlore.dev>
References: <43442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43442#issuecomment-431454498
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I imagine it's not as much of a problem in practice but I can't help but be a little uncertain about PGO'ing python using a test-suite that experiences failures (which I'm seeing on at least 3.7 and probably others).  Note that apparently the tests failing is not a build-breaker, but it does make one wonder.... what exactly are optimizing towards? :slightly_frowning_face: 

On a related note, anyone know what sort of performance benefits this gives (on whatever metrics you like)? Is it known to cause regressions in certain areas? (Presumably not many of importance since. as you say, this flag is recommended when not specified...)

-----------

This is all about optimizing the python interpreter itself, yes? Are there similar options / capabilities for optimizing (or pre-compiling bytecode at all) python packages/modules as well?
