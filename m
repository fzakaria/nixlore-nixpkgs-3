From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils conflicts with itself (due to .dev output)
Date: Thu, 22 Sep 2016 14:15:24 +0000
Message-ID: <18839.c248916115@nixpkgs.nixlore.dev>
In-Reply-To: <18839@nixpkgs.nixlore.dev>
References: <18839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18839#issuecomment-248916115
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg: Does that work for you? I get

```
$ nix-env -iA nixos.binutils.out
installing ‘binutils-2.27’
building path(s) ‘/nix/store/a08pjik14zzdf7qifc9n5vnzxgm1l113-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/nm9r5lymydnsrlxjn30ym2kix6mbyr19-binutils-2.27/bin/addr2line’ and ‘/nix/store/37hyhsfqz2wdd6gi9ns7c5h7f6gsnxbm-binutils-2.27-dev/bin/addr2line’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/f5yxclwyfpdskpg7h6y8ismab5qqzdqn-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/f5yxclwyfpdskpg7h6y8ismab5qqzdqn-user-environment.drv’ failed
```
