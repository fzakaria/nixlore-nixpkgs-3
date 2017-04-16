From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdrive: init at 2.1.0
Date: Sun, 16 Apr 2017 12:52:46 +0000
Message-ID: <24848.c294350187@nixpkgs.nixlore.dev>
In-Reply-To: <24848@nixpkgs.nixlore.dev>
References: <24848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24848#issuecomment-294350187
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made changes suggested from review by @Mic92 and @bjornfor.

**Edit:** I also added the package to top-level since I forgot that in my initial commit.

After I made the changes I ran:

```
$ nix-env -e gdrive
$ nix-env -i gdrive -f .
... truncated lines
lzjf-bash-4.4-p12/bin/bash"
/nix/store/936mlgszb7spsq4sf5ik1zxahfd7jy01-gdrive-2.1.0/share/go/src/github.com/prasmussen/gdrive/_release/upload.sh: interpreter directive changed from "/usr/local/bin/bash" to "/nix/store/fibk8jc2iwswn1q1d7aw98pcw2l3lzjf-bash-4.4-p12/bin/bash"
building path(s) ‘/nix/store/88csbvf519rv816r211bgjqwghd3xx2q-user-environment’
created 1135 symlinks in user environment

$ gdrive version
gdrive: 2.1.0
Golang: go1.8
OS/Arch: linux/amd64
```
