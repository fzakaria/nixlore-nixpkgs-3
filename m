From: "chdsbd" <chdsbd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash syntax error with python36
Date: Sat, 14 Jul 2018 15:27:54 +0000
Message-ID: <40804.c405030468@nixpkgs.nixlore.dev>
In-Reply-To: <40804@nixpkgs.nixlore.dev>
References: <40804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40804#issuecomment-405030468
X-GitHub-Login: chdsbd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I forgot about this issue.

`nix-shell -p hello` and `nix-shell --pure -p hello` both result in the same issue as above.
```
❯ /bin/bash --version
GNU bash, version 3.2.57(1)-release (x86_64-apple-darwin17)
Copyright © 2007 Free Software Foundation, Inc.

# /usr/local/bin/bash
❯ bash --version
GNU bash, version 4.4.23(1)-release (x86_64-apple-darwin17.5.0)
Copyright (C) 2016 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>

This is free software; you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
```
Here are the dtruss results:

`nix-shell -p hello`: https://gist.github.com/chdsbd/be0f89206c7b5f24dd56914ff90ebf4f

`nix-shell --pure -p hello`: https://gist.github.com/chdsbd/a8cce7e8a6019249d9cdddb2f6cd294a
