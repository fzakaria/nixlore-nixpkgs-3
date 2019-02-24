From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing IPv6 privacy extensions for undeclared interfaces
Date: Sun, 24 Feb 2019 17:26:30 +0000
Message-ID: <56306.c466796881@nixpkgs.nixlore.dev>
In-Reply-To: <56306@nixpkgs.nixlore.dev>
References: <56306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56306#issuecomment-466796881
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about my test failing but the option not working for undeclared interfaces is intended.
The linux kernel does have a sysctl option to enable privacy extensions on all interfaces, `net.ipv6.conf.all.use_tempaddr`, but it doesn't actually work because it only applies to interfaces that have yet to be created. By the time the option it is set all (physical) interfaces have been configured so it has no effect. Unfortunately they won't fix this problem so there is nothing we can do about it besides configuring each interface manually.
See https://bugzilla.kernel.org/show_bug.cgi?id=11655.
