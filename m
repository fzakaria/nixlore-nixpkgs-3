From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: preserve $MODULE_DIR
Date: Sat, 27 Dec 2014 21:37:24 +0000
Message-ID: <5466.c68190933@nixpkgs.nixlore.dev>
In-Reply-To: <5466@nixpkgs.nixlore.dev>
References: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466#issuecomment-68190933
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that kind of $MODULE_DIR "hacking" sounds unsafe to me; loading a module not built for exactly the right kernel might crash the system. If you're at all able to load it :-)

If $MODULE_DIR isn't allowed in sudo, I don't see who will have use of it. If modprobe has to work without $MODULE_DIR (both on LSB-distro and NixOS), there is no point in leaving that extra code path there. The way I see it now, given the expressed concerns, the $MODULE_DIR patch should be dropped from modprobe and be changed to check /lib/modules/ and /run/booted-system/[...].

@7c6f434c: Is that a clear "no" for this PR from your side?

(I'm still not convinced this is a real security issue, so I'll probably run with this change locally until the modprobe patch gets fixed.)
