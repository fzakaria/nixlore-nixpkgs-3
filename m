From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Datefudge
Date: Wed, 29 Jun 2016 23:55:54 +0000
Message-ID: <16610.c229523684@nixpkgs.nixlore.dev>
In-Reply-To: <16610@nixpkgs.nixlore.dev>
References: <16610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16610#issuecomment-229523684
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test is working for me on NixOS:

```
$ cd ~/Projects/nixpkgs
$ git remote add leenaars 
$ git fetch leenaars datefudge
$ git checkout datefudge
$ nix-build -A datefudge
$ ./result/bin/datefudge 2006-09-23 date
Sat Sep 23 00:00:00 UTC 2006
```

What distribution is Nix installed on? Perhaps it has something to do with permissions.
