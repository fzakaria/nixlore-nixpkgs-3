From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.30 libraries link to glibc-2.27
Date: Thu, 02 Apr 2020 14:10:51 +0000
Message-ID: <84043.c607870262@nixpkgs.nixlore.dev>
In-Reply-To: <84043@nixpkgs.nixlore.dev>
References: <84043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84043#issuecomment-607870262
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this seems to be depending on the environment.

I just built a NixOS 19.09 VM (which uses glibc-2.27) and I could reproduce the issue.
I checkout out `nixpkgs` at 318f05f7761ded5dc0f5eab1d1787006c11b00be and built `glibc` like this:

```
[root@testvm:~/nixpkgs]# nix-build -A glibc
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
[ lots of downloads ]
/nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30
```

Right now, the issue is actually reproducible:

```
[root@testvm:~/nixpkgs]# ldd ./result/lib/libpthread.so
	linux-vdso.so.1 (0x00007ffc7d98a000)
	libc.so.6 => /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libc.so.6 (0x00007f2df349e000)
	/nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f2df3677000)
```

However, when I change the environment with ``nix-shell -I nixpkgs=`pwd` -p``, the issue disappears:

```
[nix-shell:~/nixpkgs]# ldd result/lib/libpthread.so
	linux-vdso.so.1 (0x00007ffe45771000)
	libc.so.6 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libc.so.6 (0x00007f1d177c2000)
	/nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007f1d179a4000)
```

This raises the following questions for me:

* The issue only appears if you're on 19.09 and you try to use packages from 20.03 or unstable, right? (@domenkozar may I ask if that's the case in your setup as well?).
  If that's right, I guess that this appears more often due to the big version jump (I helped out shipping this update and especially 2.28 and 2.29 seemed to have relatively many changes).
* Isn't this issue 'fixable" by an upgrade to 20.03? (I couldn't reproduce this on 20.03 at least). In that case we should warn about this issue in our docs (and our release-notes) as this would reappear then after every glibc bump, right?
* Can someone explain to me, why exactly this ``nix-shell -I nixpkgs=`pwd` -p`` hack works? I'm not sure, I understand entirely, why.
