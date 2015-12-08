From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: fix missing mtools dependency
Date: Tue, 08 Dec 2015 19:56:40 +0000
Message-ID: <11549.c162996717@nixpkgs.nixlore.dev>
In-Reply-To: <11549@nixpkgs.nixlore.dev>
References: <11549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11549#issuecomment-162996717
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to actually make `mtools` a runtime dependency: `nix-store -q --tree /nix/store/k31kkci0f5w9kxa4pr7q97zd6c6zdz11-syslinux-2015-11-09 | grep mtools` returns no hits.

The references to mcopy are:

```
$ strings /nix/store/k31kkci0f5w9kxa4pr7q97zd6c6zdz11-syslinux-2015-11-09/bin/syslinux | grep mcopy                                                                                                                                                           21:52:22
mcopy -D o -D O -o - s:/ldlinux.sys
mcopy -D o -D O -o - s:/ldlinux.c32
```

So you'd have to either patch the absolute path to `mcopy` there, or use `wrapProgram`.
