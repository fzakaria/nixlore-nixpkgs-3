From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Sat, 08 Apr 2023 20:14:35 +0000
Message-ID: <54707.c1500969699@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1500969699
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An optional attribute buildSpaceRequired with an example value of "16G" (compatible with GNU dd units) for packages that require a lot of space to build would help save wasted builds in the future.

At least it would be great if we could establish some good upper bounds for memory required the few massive builds (chromium, firefox, what else?). 

The default `50%` on my 16GB laptop results in an `8GB` `/tmp`, which isn't enough for chromiumDev. @cole-h [said](https://github.com/NixOS/nixpkgs/issues/100281#issuecomment-756968394) 16GB was sufficient. Trying with

```
> sudo mount -o remount,size=80% /tmp
> mount|grep /tmp
tmpfs on /tmp type tmpfs (rw,nosuid,nodev,size=12888740k)
```
