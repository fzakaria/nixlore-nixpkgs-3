From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sat, 21 Nov 2015 00:08:10 +0000
Message-ID: <11177.c158563781@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158563781
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I can not find it, but the link that You provided was very useful. I'll look into the [proposed](http://lists.science.uu.nl/pipermail/nix-dev/2015-November/018699.html)
```
nix-store -r $(grep -l outputHash $(nix-store -qR $(nix-instantiate '<nixpkgs>' -A foobar) | grep '.drv$'))
```
but it seems to me that nobody addressed the issue that some dependencies of the nixpkgs are occasionally offline and some of the nixpkgs packages upgrade their dependencies as part of the build task. Any upgrade of dependencies can actually break a package and needs testing and probably package code modifications. In that sense I do not think that this issue should be closed, id est this bug report here should be re-opened.
