From: "abiggerhammer" <abiggerhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hammer - new package
Date: Tue, 28 Oct 2014 13:21:36 +0000
Message-ID: <4694.c60753476@nixpkgs.nixlore.dev>
In-Reply-To: <4694@nixpkgs.nixlore.dev>
References: <4694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4694#issuecomment-60753476
X-GitHub-Login: abiggerhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh. On every platform we've built on, scons picks up PKG_CONFIG_PATH from the environment, but maybe that needs to be pulled in explicitly [here](https://github.com/UpstandingHackers/hammer/blob/master/SConstruct#L17-L20). @sjmackenzie, could you try changing `ENV = {'PATH' : os.environ['PATH']}` to `ENV = {'PATH' : os.environ['PATH'], 'PKG_CONFIG_PATH' : os.environ['PKG_CONFIG_PATH']}`? If that works, I'll add it to the SConstruct (or you could just send me a PR, whatever works).

Also, for what it's worth, the glib dependency is only for the unit tests. If `scons` or `scons install` are failing because they can't find glib, that's a bug in our build script and we should fix that.
