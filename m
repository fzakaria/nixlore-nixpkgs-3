From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.11.0 -> 1.12.0
Date: Sat, 08 Dec 2018 10:59:45 +0000
Message-ID: <51720.c445450621@nixpkgs.nixlore.dev>
In-Reply-To: <51720@nixpkgs.nixlore.dev>
References: <51720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51720#issuecomment-445450621
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thanks for your interest in D and ldc.

This entire optional String block removed the variadic.d test case in the dmd testsuite for the bootstrap version of ldc.
Maybe it's not needed anymore because something was fixed in ldc 0.17.6. You could try to reproduce the problem on your machine by switching back to 0.17.5 without removing the variadic.d testcase.
In case this doesn't make any problems anymore, this entire optional block can be removed.
The comment above was just to show the error message that occurred.

There are some "Can be removed" or "TODO" comments around which should be fixable now with this new version too. Please remove those fixes too as they were fixed upstream.
