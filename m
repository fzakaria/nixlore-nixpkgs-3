From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: buildRubyGem: Don't use fetchgit with leaveDotGit
Date: Sun, 27 Sep 2015 17:17:12 +0000
Message-ID: <9830.c143577999@nixpkgs.nixlore.dev>
In-Reply-To: <9830@nixpkgs.nixlore.dev>
References: <9830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9830#issuecomment-143577999
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another idea might be to do the following:

```
$ git init && git add . && git commit -m "nix commit"
```

This has the advantage that it supports the whole git interface. We might still want to fake `git rev-parse HEAD` and similar though for version numbers.
