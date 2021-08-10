From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cockpit
Date: Tue, 10 Aug 2021 07:58:38 +0000
Message-ID: <38161.c895815500@nixpkgs.nixlore.dev>
In-Reply-To: <38161@nixpkgs.nixlore.dev>
References: <38161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38161#issuecomment-895815500
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried building newer versions of cockpit, but I kept running into
> 
> ```
> Unknown subcommand make_package_lock_json
> make[1]: *** [Makefile:9983: package-lock.json] Error 1
> ```

I was able to get past this by changing the interpreter in `build/node-modules` from `/bin/sh` to `${bash}/bin/bash`. Note that, for some reason, `/usr/bin/env bash` doesn't work. You also have to run `touch packages-lock.json`, because Nix resets its date and that breaks the "is packages-lock.json newer than packages.json" check.

I also had to replace `#!/usr/bin/env node` with `#!${node}/bin/node` in `tools/webpack-make`.

What's odd is that all of the scripts run correctly when run from `nix-shell ./cockpit.nix --pure`.

When this is done, `tools/webpack-make` will just error with "Cannot find module stdio".
