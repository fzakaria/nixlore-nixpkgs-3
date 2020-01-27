From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling glibc for aarch64 on macOS fails
Date: Mon, 27 Jan 2020 05:17:05 +0000
Message-ID: <78590.c578595082@nixpkgs.nixlore.dev>
In-Reply-To: <78590@nixpkgs.nixlore.dev>
References: <78590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78590#issuecomment-578595082
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very new to Nix, but I'm trying to investigate this problem to the best of my ability. Apparently `/nix/store/igqi6m3z9v5pc4rz5gcginjwnv788whi-glibc-2.27-aarch64-unknown-linux-gnu.drv` which is a dependency of the package, produces build artifacts separately:
```
[("bin","/nix/store/xcp22f640jc3ymqmvdjggfmcwkzi3kr1-glibc-2.27-aarch64-unknown-linux-gnu-bin","",""),
("debug","/nix/store/i5kk87a4gzv7vvba0gnvax1rrdnhmjcr-glibc-2.27-aarch64-unknown-linux-gnu-debug","",""),
("dev","/nix/store/5kinp1a0wixih3awjm4kfz31iyg2dhjm-glibc-2.27-aarch64-unknown-linux-gnu-dev","",""),
("out","/nix/store/9qxmc4vs26kbhg85wvrsbaa1xyn9g1m9-glibc-2.27-aarch64-unknown-linux-gnu","",""),
("static","/nix/store/23jvjfvshd9mmm4120rn93xyqd5109lm-glibc-2.27-aarch64-unknown-linux-gnu-static","","")],
```
In order: binaries, debug info (?), headers, libs, docs & other build artifacts, static libraries/objects. Out of these, debug info doesn't get outputted for some reason. There is a switch `separateDebugInfo` that may have something to do with this: https://github.com/thefloweringash/nixpkgs/blob/b5a45106ae351e5332abd96605560aa91e8c8679/pkgs/development/libraries/glibc/default.nix#L146
