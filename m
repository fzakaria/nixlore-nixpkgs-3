From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ttyrec: open(fd, O_RDWR): Bad address
Date: Wed, 19 Dec 2018 11:43:42 +0000
Message-ID: <52491.c448566019@nixpkgs.nixlore.dev>
In-Reply-To: <52491@nixpkgs.nixlore.dev>
References: <52491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52491#issuecomment-448566019
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have read:

>ttyrec fails to properly record any terminal size other than 80x24 and it has issues with glitching

so i tried it in a terminal with that resolution, but still got the same problem. Seems like the tool is just too old.

```
[davidak@ethmoid:~]$ resize
COLUMNS=80;
LINES=24;
export COLUMNS LINES;

[davidak@ethmoid:~]$ ttyrec 
open(fd, O_RDWR): Bad address
```
