From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Sun, 30 Aug 2015 22:32:22 +0000
Message-ID: <9044.c136210601@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-136210601
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of our invocations are to find executable scripts which is probably better expressed as `find -type f -executable`. BSD find (OSX) doesn't support that flag unfortunately.

According to the findutils-4.4.2 man pages the `-perm +` option is deprecated because of unexpected behaviour when using symbolic values but we always use numeric values. Also the + option is part of the POSIX standard so it's probably here to stay for a long time. Maybe it would be easier to revert until the darwin-pure environment is finished ?
