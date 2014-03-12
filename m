From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apt-offline: offline APT package manager
Date: Wed, 12 Mar 2014 10:55:12 +0000
Message-ID: <1837.c37395884@nixpkgs.nixlore.dev>
In-Reply-To: <1837@nixpkgs.nixlore.dev>
References: <1837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1837#issuecomment-37395884
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't set `meta.platforms` for this package unless you know for sure that other platforms cannot build it! Commit c6e4e36 really should have set `meta.hydraPlatforms`. In its current state, users running non-Linux platforms cannot build this package, because nix-env will refuse to do so, claiming that other platforms aren't supported, which is clearly wrong:

```
$ nix-env -iA apt-offline --argstr system x86_64-darwin
error: user-thrown exception: the package ‘python2.7-apt-offline-1.3’ in «unknown-file» is not supported on ‘x86_64-darwin’
(use `--show-trace' to show detailed location information)
```
