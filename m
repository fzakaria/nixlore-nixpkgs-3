From: "angordeyev" <angordeyev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sat, 09 Nov 2019 00:26:11 +0000
Message-ID: <73077.c552042118@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552042118
X-GitHub-Login: angordeyev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdg-open with LD_PRELOAD does not open site. Here is the trace:
```
execve("/run/current-system/sw/bin/xdg-open", ["xdg-open", "https://nixos.org"], 0x7ffec641e540 /* 94 vars */) = 0

execve("/run/current-system/sw/bin/kde-open5", ["kde-open5", "https://nixos.org"], 0x64c008 /* 94 vars */) = 0
...
execve("/nix/store/m3la2bcdhzd48h9x5g3mnz9s55c5ipw5-kde-cli-tools-5.16.5/bin/.kde-open5-wrapped", ["/run/current-system/sw/bin/kde-o"..., "https://nixos.org"], 0x15ea008 /* 93 vars */) = 0
...
access("https://nixos.org", F_OK) = -1 ENOENT (No such file or directory)
...
[pid  5178] sendmsg(9, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\1\0\1P\0\0\0\36\0\0\0\200\0\0\0\1\1o\0\n\0\0\0/KLaunch"..., iov_len=144}, {iov_base="\21\0\0\0https://nixos.org\0\0\0003\0\0\0loca"..., iov_len=80}], msg_iovlen=2, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 224
```
I have compared it with the trace without LD_PRELOAD, it contains the following string that the log upper does not have:
```
[pid 10749] execve("/run/current-system/sw/bin/chromium", ["/run/current-system/sw/bin/chrom"..., "https://nixos.org"], 0x10001c0 /* 93 vars */ <unfinished ...>
```
