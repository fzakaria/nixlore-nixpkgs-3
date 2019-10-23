From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.0 -> 1.1
Date: Wed, 23 Oct 2019 09:54:42 +0000
Message-ID: <71612.c545365625@nixpkgs.nixlore.dev>
In-Reply-To: <71612@nixpkgs.nixlore.dev>
References: <71612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71612#issuecomment-545365625
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let’s see what it says when we only run that one.

@GrahamcOfBorg build bazel.tests.shebang

Btw, we have a million of these warnings:
```
/nix/store/rlwl76pcfzh9pmjx0mynpdb2spm49qmj-bash-4.4-p23/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.ISO-8859-1): No such file or directory
```

Maybe we should add the locale archive. But I wonder why ISO-8859-1 anyway. Maybe that’s a bug.
