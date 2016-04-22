From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd service: run in foreground so we can avoid the ugly postStart hack
Date: Fri, 22 Apr 2016 10:22:00 +0000
Message-ID: <14881.c213369352@nixpkgs.nixlore.dev>
In-Reply-To: <14881@nixpkgs.nixlore.dev>
References: <14881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14881#issuecomment-213369352
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the upstream init script for nscd and all is does when launching is `daemon /usr/sbin/nscd`. So upstream doesn't seem to care if the daemon is actually able to answer requests. 

Secondly, in nixpkgs I found 19 instances of daemons defined as `Type = simple` (this excludes services that have no type definition and therefore have their type implicitly set to `simple`. Those daemons are also assumed up as soon as systemd has launched them.

If it is critical that `nscd` is actually able to actually reply before systemd continues, we can keep the postStart bit, but we definitely should still change the type to simply and get rid of the PIDfile.
