From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird doesn't start with grsecurity enabled
Date: Fri, 14 Oct 2016 07:44:06 +0000
Message-ID: <19403.c253731701@nixpkgs.nixlore.dev>
In-Reply-To: <19403@nixpkgs.nixlore.dev>
References: <19403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19403#issuecomment-253731701
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did that : 

```
$ git clone github:joachifm/nixpkgs
$ cd nixpkgs
$ git checkout thunderbird-pax
$ nix-env -i thunderbird -f default.nix
[ enable security.grsecurity.enable = true; and reboot ]
$ thunderbird
out of memory
Assertion failure: [unhandlable oom] OOM in createJitRuntime, at /tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/js/src/jscntxt.cpp:1228
[1]    3859 segmentation fault  thunderbird
$ paxctl -v $(where thunderbird)
- PaX flags: -------x-e-- [/home/symphorien/.nix-profile/bin/thunderbird]
    RANDEXEC is disabled
    EMUTRAMP is disabled
```

Apparently it doesn't work. Should I compile thunderbird while the kernel is hardened ? Does it make any difference ?
