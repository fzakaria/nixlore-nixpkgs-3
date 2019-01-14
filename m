From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Mon, 14 Jan 2019 01:15:20 +0000
Message-ID: <53672.c453883223@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-453883223
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both don't work if you run them through `bash`, running them through `perl` and works though. I'll see if I can compile `5.0-rc2` fast enough before I can goto bed.

Using `chmod +x` beforehand also seems to make it work.

```
~/Downloads/tests
➜ ls
test1  test2

~/Downloads/tests
➜ cat test1
#!/usr/bin/env perl
use constant;
print 'ok';

~/Downloads/tests
➜ cat test2
#! /usr/bin/env perl
use constant;
print 'ok'

~/Downloads/tests
➜ bash test1
test1: line 2: use: command not found
test1: line 3: print: command not found

~/Downloads/tests
➜ bash test2
test2: line 2: use: command not found
test2: line 3: print: command not found

~/Downloads/tests
➜ perl test1
ok%

~/Downloads/tests
➜ perl test2
ok%

~/Downloads/tests
➜ chmod +x test1 test2

~/Downloads/tests
➜ ./test1
ok%

~/Downloads/tests
➜ ./test2
ok%

~/Downloads/tests
➜ uname -a
Linux nixos 5.0.0-rc1 #1-NixOS SMP Mon Jan 7 01:08:20 UTC 2019 x86_64 GNU/Linux
```

Still seems to be a problem on `5.0.0-rc1`, using `nixos-rebuild switch`.

Still occuring on `5.0.0-rc3`.
