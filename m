From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-babel: 0.12.2 -> 1.0.0
Date: Wed, 25 Mar 2020 15:06:04 +0000
Message-ID: <83314.c603893238@nixpkgs.nixlore.dev>
In-Reply-To: <83314@nixpkgs.nixlore.dev>
References: <83314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83314#issuecomment-603893238
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Might be some spurious timeout because `nix-review` was building so many things at once. That shouldn't happen, but maybe it did. Would love to see the log of the original failure. If its still there, you might be able to dig it up with

```
find /nix/var/log/nix/drvs/ -name '*-sage-tests*' -mtime 2
```

which will find all logs of the sage testsuite from builds that occurred in the last two days. You can then inspect the actual logs with `nix log` while stripping one slash, i.e. translate

```
/nix/var/log/nix/drvs/82/sxc5m1a5rn82i8rd5pmr0f2bbqssyh-sage-tests-9.0.drv.bz2
```

to

```
nix log 82sxc5m1a5rn82i8rd5pmr0f2bbqssyh-sage-tests-9.0.drv
```

@GrahamcOfBorg build sage
