From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox seems to have a runtime dependency on "which"
Date: Sun, 10 Mar 2013 09:08:11 +0000
Message-ID: <267.c14678487@nixpkgs.nixlore.dev>
In-Reply-To: <267@nixpkgs.nixlore.dev>
References: <267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267#issuecomment-14678487
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: I'm certainly not against the idea, although in some cases it might not be worth it (if it's called from a standard binary). You might also compare the dependencies, although bash is everywhere so it doesn't really matter...

```
$ nix-store -qR `which which`
/nix/store/i99lwxcjhkycy71qj8dj2v7kkm4bjshl-linux-headers-3.7.1
/nix/store/zpr8jdx10napidkyz62f3nzl5fm87jyr-glibc-2.17
/nix/store/d41xw7hfs2lywfzh48zsjb3r8xvksffz-which-2.20
```

```
$ nix-store -qR `which sh`
/nix/store/i99lwxcjhkycy71qj8dj2v7kkm4bjshl-linux-headers-3.7.1
/nix/store/zpr8jdx10napidkyz62f3nzl5fm87jyr-glibc-2.17
/nix/store/92c83msl08gdj9af45n3ggv9c0cfjkd9-zlib-1.2.7
/nix/store/hi387lq9x38cfwb915vv4b0zdh76wazc-gcc-4.6.3
/nix/store/yw62q6acrpjnx2r1zg9bzsn7xld1y00s-bash-4.2-p42
/nix/store/ml128hlikbl14q4cwviafpaskskx1a3f-ncurses-5.9
/nix/store/jc2zhcwlzs5jjjqcw0wgxc3pkv7x4qqd-readline-6.2
/nix/store/985xf0pfq0dnv64gz2nj9zqycakq399f-bash-4.2-p42
```
