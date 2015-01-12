From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium not starting up since latest kernel update
Date: Mon, 12 Jan 2015 17:49:56 +0000
Message-ID: <5730.c69612299@nixpkgs.nixlore.dev>
In-Reply-To: <5730@nixpkgs.nixlore.dev>
References: <5730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5730#issuecomment-69612299
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant strace here:

```
[pid 19171] open("/proc/19173/gid_map", O_RDWR) = 13
[pid 19171] getegid()                   = 100
[pid 19171] write(13, "0 100 1", 7)     = -1 EPERM (Operation not permitted)
[pid 19171] write(2, "Can't write to gid_map.", 23Can't write to gid_map.) = 23
```
