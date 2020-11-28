From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Sat, 28 Nov 2020 12:24:30 +0000
Message-ID: <35464.c735225076@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-735225076
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cirno-999 To confirm, try running `lsof -Uap (pidof gpg-agent)` and `strace gpg-connect-agent /bye 2>&1 | grep S.gpg-agent` and post te output.

[cirno@berlin:~]$ lsof -Uap $(pidof gpg-agent)
COMMAND    PID  USER   FD   TYPE             DEVICE SIZE/OFF    NODE NAME
gpg-agent 7373 cirno    3u  unix 0x0000000000000000      0t0 2147950 /run/user/1002/gnupg/S.gpg-agent type=STREAM
gpg-agent 7373 cirno    4u  unix 0x0000000000000000      0t0 2147952 /run/user/1002/gnupg/S.gpg-agent.extra type=STREAM
gpg-agent 7373 cirno    5u  unix 0x0000000000000000      0t0 2147954 /run/user/1002/gnupg/S.gpg-agent.browser type=STREAM
gpg-agent 7373 cirno    6u  unix 0x0000000000000000      0t0 2147956 /run/user/1002/gnupg/S.gpg-agent.ssh type=STREAM

[cirno@berlin:~]$ strace gpg-connect-agent /bye 2>&1 | grep S.gpg-agent
stat("/run/user/1002/gnupg/S.gpg-agent", {st_mode=S_IFSOCK|0700, st_size=0, ...}) = 0
stat("/run/user/1002/gnupg/S.gpg-agent", {st_mode=S_IFSOCK|0700, st_size=0, ...}) = 0
connect(3, {sa_family=AF_UNIX, sun_path="/run/user/1002/gnupg/S.gpg-agent"}, 34) = 0
