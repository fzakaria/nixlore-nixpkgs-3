From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autoexpect can't find package Expect
Date: Mon, 27 Apr 2015 23:58:29 +0000
Message-ID: <4935.c96853469@nixpkgs.nixlore.dev>
In-Reply-To: <4935@nixpkgs.nixlore.dev>
References: <4935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4935#issuecomment-96853469
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this issue has been fixed and can be closed:

```
% nix-env -iA nixpkgs.expect
installing ‘expect-5.45’

% autoexpect
autoexpect started, file is script.exp

% echo


%
autoexpect done, file is script.exp

% tail script.exp
expect -exact[24m[1m[31me[24m[1m[31mc[1m[31mh[0m[39m"
send -- "o"
expect -exac[0m[32me[0m[32mc[0m[32mh[32mo[39m"
send -- "\r"
expect -exact "[?1l\r\r
\\r
[1m[3m%[23m[1m[0m                                                                                                                                                                                                                      \r \r\\r[0m[23m[24m[J\[[31mjchee[00m@[35mscriptura[00m:[34m~/packages/nixpkgs[00m on [32mupstream_staging[00m\][00m\r
% [K[?1h"
send -- ""
expect eof
```
