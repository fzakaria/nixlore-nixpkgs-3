From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.bump2version: init at 1.0.0
Date: Fri, 14 Feb 2020 03:01:02 +0000
Message-ID: <80053.r358686779@nixpkgs.nixlore.dev>
In-Reply-To: <80053@nixpkgs.nixlore.dev>
References: <80053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80053#pullrequestreview-358686779
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stepping back, I think this package is mean to be used through it' cli. If it's mean to be a command-line utility, it doesn't really need to go to into `python-modules`.

It could just be included in `gitAndTools`, and do something like:
```
  bump2version = python3.pkgs.callPackage ./bump2version { };
```
