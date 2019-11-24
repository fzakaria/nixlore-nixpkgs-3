From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sun, 24 Nov 2019 11:34:51 +0000
Message-ID: <73570.c557880240@nixpkgs.nixlore.dev>
In-Reply-To: <73570@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#issuecomment-557880240
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue i'm seeing now is that calling the `$(nix-build -A bs-platform)/bin/bsb` from my bs project, I'll get:
```
File "bsconfig.json", line 1
Error: package bs-platform is not found 
It's the basic, required package. If you have it installed globally,
Please run `npm link bs-platform` to make it available
```
Basically because it'll look for bs-platform under `node_modules/`. It _almost_ works to `npm link` under `/nix/store/j1b50h2dpyds43dfm6gxpydjf6fn981h-bs-platform-6.2.1`, but hits a snag trying to `chmod -x` inside a read-only directory.

Relevant discussion here: https://github.com/BuckleScript/bucklescript/issues/3276

Maybe we want `bsPackages` in Nix too :)
