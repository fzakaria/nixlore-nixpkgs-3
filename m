From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default applications for xserver specified by mime types
Date: Sat, 31 Jan 2015 11:41:08 +0000
Message-ID: <5966.c72314541@nixpkgs.nixlore.dev>
In-Reply-To: <5966@nixpkgs.nixlore.dev>
References: <5966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5966#issuecomment-72314541
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a bug that has a bigger priority...
(At least) in E19 it has own cache for default apps, and it only refreshes when desktop file name changes, example:
desktop file name is generated from:

```
name = (zeroArgv (lastInPath exec));
```

ex: from `/nix/store/hash-app-0.1/bin/app --switch1 arg1` -> `name` == `"app"`

so it does not distinguish these entries:

```
exec = "/nix/store/hash-app-0.1/bin/app --switch1 arg1"
```

and

```
exec = "/nix/store/hash-app-0.1/bin/app"
```

and

```
exec = "app"
```

Solution 1: get a hash (somehow - runCommand?) from `exec` parameter and stick it in the name example `"${name}-${hash}.desktop"`, (the desktopName - the name which we see inside for example file managers.. will stay the same - without hash in its name), with this solution I can not use the hash from the file path as path can be like this: `"/run/current-system/sw/bin/app"`, but this solution seems over-engineered...

suggestions?
