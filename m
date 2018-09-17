From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elementary-xfce-icon-theme: 0.12 -> 0.13
Date: Mon, 17 Sep 2018 23:17:14 +0000
Message-ID: <46809.c422202033@nixpkgs.nixlore.dev>
In-Reply-To: <46809@nixpkgs.nixlore.dev>
References: <46809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46809#issuecomment-422202033
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on darwin looks like another instance of #39308, probably due to case conflicts in file names:

```
$ ls -l $(find | sort --ignore-case | uniq --ignore-case --repeated --all-repeated)
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/128/Terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/128/terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/16/Terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/16/terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/22/Terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/22/terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/24/Terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/24/terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/32/Terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/32/terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/48/Terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/48/terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/64/Terminal.svg -> utilities-terminal.svg
lrwxrwxrwx 1 nixbld nixbld 22 Jan  1  1970 ./elementary-xfce/apps/64/terminal.svg -> utilities-terminal
```

This is currently an issue for Darwin.

Fixed by restricting to linux platforms.
