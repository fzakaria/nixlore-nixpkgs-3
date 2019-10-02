From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lxd: 3.13 -> 3.18
Date: Wed, 02 Oct 2019 05:03:30 +0000
Message-ID: <70209.r296013391@nixpkgs.nixlore.dev>
In-Reply-To: <70209@nixpkgs.nixlore.dev>
References: <70209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70209#pullrequestreview-296013391
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

noticed the shared libraries in libco-canonical don't have execute permissions

```
[nix-shell:/home/jon/.cache/nix-review/pr-70209/results]$ ls -lg libco-canonical/lib/
.r--r--r-- 7.9k root root 31 Dec  1969 libco.a
lrwxrwxrwx   14 root root 31 Dec  1969 libco.so -> libco.so.0.1.0
lrwxrwxrwx   14 root root 31 Dec  1969 libco.so.0 -> libco.so.0.1.0
.r--r--r--  20k root root 31 Dec  1969 libco.so.0.1.0
dr-xr-xr-x    - root root 31 Dec  1969 pkgconfig

[nix-shell:/home/jon/.cache/nix-review/pr-70209/results]$ ls -lg raft-canonical/lib/
.r-xr-xr-x  969 root root 31 Dec  1969 libraft.la
lrwxrwxrwx   16 root root 31 Dec  1969 libraft.so -> libraft.so.0.0.7
lrwxrwxrwx   16 root root 31 Dec  1969 libraft.so.0 -> libraft.so.0.0.7
.r-xr-xr-x 197k root root 31 Dec  1969 libraft.so.0.0.7
dr-xr-xr-x    - root root 31 Dec  1969 pkgconfig
```

for some closure improvements, i would add `outputs = [ "out" "dev" ];` so that the pkgconfig and headers are only used during builds. But the libraries are so small in size it probably won't make too much of a difference.
