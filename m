From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dyld: Symbol not found: ___CFObjCIsCollectable
Date: Tue, 14 Aug 2018 22:03:22 +0000
Message-ID: <45042.c413031009@nixpkgs.nixlore.dev>
In-Reply-To: <45042@nixpkgs.nixlore.dev>
References: <45042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45042#issuecomment-413031009
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I was expecting this to be the problem but that doesn't seem to be it. I was expecting our version not to have it while libsecurity is expecting it to be there.

```
$ nm -g /nix/store/36ph03q316x86rdyvx63ha2kl51f84dm-CF-osx-10.10.5/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation | grep ___CFObjCIsCollectable
00000000000f6970 S ___CFObjCIsCollectable
$ nm -g /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation | grep ___CFObjCIsCollectable
00000000005e68d0 S ___CFObjCIsCollectable
```
