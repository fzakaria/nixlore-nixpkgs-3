From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin packages get linked with two different copies of system framework, causing strange runtime errors
Date: Sat, 19 Nov 2016 18:23:17 +0000
Message-ID: <12346.c261730575@nixpkgs.nixlore.dev>
In-Reply-To: <12346@nixpkgs.nixlore.dev>
References: <12346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12346#issuecomment-261730575
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `DYLD_FRAMEWORK_PATH` seems to work out as a quick workaround:

```
johannes@dev-johbo: ~/wo/watchdog (v0.8.3)
$ nix-build ~/wo/nixpkgs/default.nix -A python35Packages.watchdog
/nix/store/r7k7ycb59iykqfbjjsgqf6gcx7f6a4x1-python3.5-watchdog-0.8.3

johannes@dev-johbo: ~/wo/watchdog (v0.8.3)
$ ./result/bin/watchmedo log
Segmentation fault: 11

johannes@dev-johbo: ~/wo/watchdog (v0.8.3)
$ DYLD_FRAMEWORK_PATH=/System/Library/Frameworks ./result/bin/watchmedo log
```

The last command seems to work, at least it does not segfault ;)
