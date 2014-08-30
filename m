From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove useless use of undocumented submodules.
Date: Sat, 30 Aug 2014 16:21:02 +0000
Message-ID: <3864.c53963012@nixpkgs.nixlore.dev>
In-Reply-To: <3864@nixpkgs.nixlore.dev>
References: <3864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3864#issuecomment-53963012
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So if you can test it right now on a productiontest system, …

Sadly no, I do not use nsd.  I just noticed these bad patterns, and tested by generating the manual.  All options access should remain identical, and thus it should not change the behaviour unless someone wanted to use mkOverride / mkOrder in strange ways.

I would love to have an example of nsd, I think we should avoid using the childContent attribute and stacking zone options multiple times.  A solution would be to refer to the parent / child attributes of the same set.

```
myZone = {
  childContent = [ "childZone" ];
  …
};

childZone = …
```

but this is another issue.
