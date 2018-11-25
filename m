From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase and kbfs versions are old and do not function
Date: Sun, 25 Nov 2018 10:40:35 +0000
Message-ID: <50999.c441430796@nixpkgs.nixlore.dev>
In-Reply-To: <50999@nixpkgs.nixlore.dev>
References: <50999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50999#issuecomment-441430796
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace that's the message from syslog:

```
[WARN kbfs(PRE) prefetcher.go:683] 016 error prefetching block 0100e7c14be43b0beed4a6967db1c4ec00ec70b1f70153415545a351f6f4af548c: Couldn't get block 0100e7c14be43b0beed4a6967db1c4ec00ec70b1f70153415545a351f6f4af548c, canceling [tags:FBOID=izSnDR9wEAM8eTJZSoAhjw]
```
and the nix-info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.4, NixOS, 18.09.1420.5d4a1a3897e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1400.636b2b2da96, nixos-unstable-19.03pre158041.179b8146e66"`
 - channels(admin): `""`
 - nixpkgs: `/nix/store/19wjsihri736bw82wscgn8745cnw5k4y-nixexprs.tar.xz`
```

imho it's something about kbfs itself and not nix, after upgrading to latest version of kbfs (leaving keybase client at old version) the syslog message doesn't disappear, but at least kbfs functions.
