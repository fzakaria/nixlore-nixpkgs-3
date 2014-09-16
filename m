From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ant: missing dependency on JRE, needed at runtime
Date: Tue, 16 Sep 2014 02:38:52 +0000
Message-ID: <4105.c55687875@nixpkgs.nixlore.dev>
In-Reply-To: <4105@nixpkgs.nixlore.dev>
References: <4105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4105#issuecomment-55687875
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the reasoning in that commit. ant doesn't just manage java builds, it needs java to run. This is like not only failing to bundle gcc with make (which makes sense) but also failing to bundle glibc with make and finding it dynamically at runtime.

And if overriding a single drop-in replacement dependency one level deep is too onerous perhaps we should reconsider our package composition style?
