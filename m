From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Mon, 05 Aug 2019 22:52:33 +0000
Message-ID: <65802.c518430666@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-518430666
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is due to glibc memory fragmentation. It could be tested like
`MALLOC_ARENA_MAX=4 "sage" -t --nthreads ...` in the installCheckPhase.
That is a pretty low default, normal is 8 x cores, which for the Ryzen machine in vcunat's log is already enough to exhaust 16GB fully.
See also https://issues.apache.org/jira/browse/HADOOP-7154 but a search with that flag will show many similar instances of java programs where this happens.
