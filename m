From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim: markdown syntax highlighting broken
Date: Fri, 27 Mar 2020 12:52:18 +0000
Message-ID: <83491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83491
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The syntax-highlighting for vim is broken in the current stable version (nixos-19.09, vim-8.2.0013),
especially terminating asterisks do not work.
See also: https://bugzilla.redhat.com/show_bug.cgi?id=1785978

## Steps to reproduce

Open vim, set filetype=markdown, enter `This is **bold**, but this should be normal.`
The syntax-highlighting now renders `**, but this should be normal.` as italics.

## Solution/Workaround

vim from unstable (vim-8.2.343) works again.
So please fix in stable or update stable.

## Technical details

broken version:
```
$ vim --version
VIM - Vi IMproved 8.2 (2019 Dec 12, compiled Jan  1 1970 00:00:01)
Included patches: 1-13
```

working version from unstable:
```
$ vim --version
VIM - Vi IMproved 8.2 (2019 Dec 12, compiled Jan  1 1970 00:00:01)
Included patches: 1-343
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83491
