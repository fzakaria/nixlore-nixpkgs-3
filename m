From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Sat, 14 Dec 2019 19:14:35 +0000
Message-ID: <68035.c565744141@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-565744141
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a new attempt based on a slightly different principle.

```
Exec=/usr/bin/klystrack
```
is translated to
```
Exec=/bin/sh -c "x='klystrack'; if test -x '/nix/store/5dpaj5kh7qyjxs0z1r8212f7hf35b5nd-klystrack-1.7.6/bin/klystrack'; then x='/nix/store/5dpaj5kh7qyjxs0z1r8212f7hf35b5nd-klystrack-1.7.6/bin/klystrack'; fi; exec \$x \"\$@\"" "klystrack"
```

In other words:
* if the store path is still there, the absolute path is used
* if the desktop file has been copied by a desktop environment, and then the store path garbage collected, the desktop file falls back to $PATH.

This should solve the problem of https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-533310768

Tested on a few examples with xdg-open and thunar on xfce. Validated a few examples with `desktop-file-validate`. Therefore the quoting should be right.

This should apply equally well to autostart file, I think.
Also, it only depends on the POSIX semantics of `/bin/sh` so it should be as portable as possible.

If there is interest, I will fix the doc and solve the merge conflict.
