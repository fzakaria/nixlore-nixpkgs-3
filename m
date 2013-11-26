From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes the git installation on Darwin
Date: Tue, 26 Nov 2013 14:46:57 +0000
Message-ID: <1277.c29297507@nixpkgs.nixlore.dev>
In-Reply-To: <1277@nixpkgs.nixlore.dev>
References: <1277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1277#issuecomment-29297507
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I have changed the platforms to "unix", I suspect it's going to compile find on the bsds if it's working on darwin.

When I try to install git I'm getting the following error:

```
$ nix-env -i git
installing `git-1.8.4.3-full'
error: user-thrown exception: the package ‘xmlto-0.0.23’ in «unknown-file» is not supported on ‘x86_64-darwin’
(use `--show-trace' to show detailed location information)
```

I supposed that hydra is not able to pre-build git if that dependency is failing (?).
