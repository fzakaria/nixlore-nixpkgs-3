From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.6.6 -> 0.6.7
Date: Fri, 03 May 2019 04:49:39 +0000
Message-ID: <60769.c488932592@nixpkgs.nixlore.dev>
In-Reply-To: <60769@nixpkgs.nixlore.dev>
References: <60769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60769#issuecomment-488932592
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, this was my first attempt at a contribution to nixpkgs, I'm still trying to figure out exactly how one tests a change like this locally.

You ticked the boxes for building it locally and testing the binaries - (how) did you do that?

> I suspect there is another sha256 that needs to be updated - I'll take another stab at it - thanks for posting the command you ran!

Yeah, you correctly updated the `src.sha256` but the one of `node_modules` depends on that, so you have to update that as well. I don't know how to check that via commandline so I'd just copy the correct hash from the error message.

Then you can do (from the top level of the nixpkgs repo):

```
$ nix-build -A rambox
$ ./result/bin/rambox
```

Seems to run fine for me, when I update the other hash, too :)
