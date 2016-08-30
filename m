From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Tue, 30 Aug 2016 11:06:04 +0000
Message-ID: <17902.c243406006@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-243406006
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp Are you on 10.9? I think I got rid of some compatibility shims for 10.9 recently that would cause issues like that, because they were a pain to maintain and I figured most Mac users would have moved on by now

> On Aug 29, 2016, at 13:58, Josef Kemetmüller notifications@github.com wrote:
>
> After rebasing on upstream/master I suddenly get the following problem:
>
> knedlbook:tmp sepp$ nix-env -f $NIXPKGS -iA python35
> installing ‘python3-3.5.2’
> these derivations will be built:
>   /nix/store/w5lf06s47chz1wrh028x99qgk9abb10g-python3-3.5.2.drv
> these paths will be fetched (14.52 MiB download, 14.52 MiB unpacked):
>   /nix/store/xbgpq4ph7r3vkqm6ws3rq64ij6yg9hkm-Python-3.5.2.tar.xz
> fetching path ‘/nix/store/xbgpq4ph7r3vkqm6ws3rq64ij6yg9hkm-Python-3.5.2.tar.xz’...
>
> **\* Downloading ‘https://cache.nixos.org/nar/03wvgy4jki2d07slfkv9ixbpa9fwr55nx3p1wxbx6l56n4ql7vf9.nar.xz’ to ‘/nix/store/xbgpq4ph7r3vkqm6ws3rq64ij6yg9hkm-Python-3.5.2.tar.xz’...
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100 14.5M  100 14.5M    0     0  2044k      0  0:00:07  0:00:07 --:--:-- 2467k
>
> building path(s) ‘/nix/store/p5cdvfq2qzavaaijlm2p3qwbqyvhs9l8-python3-3.5.2’
> unpacking sources
> unpacking source archive /nix/store/xbgpq4ph7r3vkqm6ws3rq64ij6yg9hkm-Python-3.5.2.tar.xz
> dyld: lazy symbol binding failed: Symbol not found: _mkdirat
>   Referenced from: /nix/store/iigawjrnbhq0l3nn9k38yybija3fl3f0-gnutar-1.29/bin/tar
>   Expected in: /usr/lib/libSystem.B.dylib
>
> dyld: Symbol not found: _mkdirat
>   Referenced from: /nix/store/iigawjrnbhq0l3nn9k38yybija3fl3f0-gnutar-1.29/bin/tar
>   Expected in: /usr/lib/libSystem.B.dylib
>
> /nix/store/v5mjlz5xpcvr8ks8a3yyh5yjvb4xvbia-stdenv-darwin/setup: line 531: 73739 Broken pipe: 13         xz -d < "$fn"
>      73740 Trace/BPT trap: 5       | tar xf -
> do not know how to unpack source archive /nix/store/xbgpq4ph7r3vkqm6ws3rq64ij6yg9hkm-Python-3.5.2.tar.xz
> builder for ‘/nix/store/w5lf06s47chz1wrh028x99qgk9abb10g-python3-3.5.2.drv’ failed with exit code 1
> error: build of ‘/nix/store/w5lf06s47chz1wrh028x99qgk9abb10g-python3-3.5.2.drv’ failed
> I don't think this should be related to the changes made by me, but so I can't test if it builds probably.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
