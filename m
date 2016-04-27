From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent module: run in foreground as upstream recommends
Date: Wed, 27 Apr 2016 05:40:25 +0000
Message-ID: <14994.c214976789@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994#issuecomment-214976789
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just because something is forking, doesn't mean it's ready.

Sure, I still hold that you need to know quite a lot about what a daemon is doing to sanely infer anything from the existence of files, whereas `fork()` is a long-standing convention.

> Do you have an example of units where we absolutely can only continue if the service is actually ready?

No. The issues I typically encounter have to do with ordering, not readiness. Most of the services I use don't appear to expect anything more than "this process is running and will eventually respond".
