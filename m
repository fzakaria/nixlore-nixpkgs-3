From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: fix strace-graph shebang which points to perl
Date: Fri, 03 Apr 2020 00:44:16 +0000
Message-ID: <84133.c608168271@nixpkgs.nixlore.dev>
In-Reply-To: <84133@nixpkgs.nixlore.dev>
References: <84133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84133#issuecomment-608168271
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either this is broken or I don't understand how to use it:
```
[nix-shell:~/.cache/nixpkgs-review/pr-84133]$ strace -f -o log -t -q -s 100 bash -c 'sleep 5 & sleep 10'

[nix-shell:~/.cache/nixpkgs-review/pr-84133]$ strace-graph log
Hexadecimal number > 0xffffffff non-portable at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 126, <> line 1.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 1: missing comma.
Use of uninitialized value $filename in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 220, <> line 1.
Use of uninitialized value in string ne at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 221, <> line 1.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 348.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 348: cannot parse line.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 353.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 353: cannot parse line.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 356.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 356: cannot parse line.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 364.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 364: cannot parse line.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 365.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 365: cannot parse line.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 368.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 368: cannot parse line.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 369.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 369: cannot parse line.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 372.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 372: cannot parse line.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 373.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 373: cannot parse line.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 377.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 377: cannot parse line.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 378.
/nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph: log: 378: cannot parse line.
Use of uninitialized value $result in pattern match (m//) at /nix/store/zrxdmn5c1348dwjmff2335ayq9ppjx9l-strace-5.5/bin/strace-graph line 79, <> line 381.
```
That's followed by many many more error messages. It seems to completely fail to parse the log file.
