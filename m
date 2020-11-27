From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Fri, 27 Nov 2020 19:12:50 +0000
Message-ID: <35464.c734957450@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-734957450
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/nix-config]$ lsof -Uap $(pidof gpg-agent)
COMMAND     PID USER   FD   TYPE             DEVICE SIZE/OFF    NODE NAME
gpg-agent 24537 srid    1u  unix 0x0000000000000000      0t0 1371850 type=STREAM (CONNECTED)
gpg-agent 24537 srid    2u  unix 0x0000000000000000      0t0 1371850 type=STREAM (CONNECTED)
gpg-agent 24537 srid    3u  unix 0x0000000000000000      0t0   84811 /run/user/1000/gnupg/S.gpg-agent type=STREAM (LISTEN)

[nix-shell:~/nix-config]$ stat /run/user/1000/gnupg/S.gpg-agent
stat: cannot statx '/run/user/1000/gnupg/S.gpg-agent': No such file or directory

[nix-shell:~/nix-config]$ ls -al /run/user/1000/gnupg/
total 0
drwx------  2 srid users  40 Nov 27 14:11 .
drwx------ 16 srid users 600 Nov 27 12:38 ..

[nix-shell:~/nix-config]$
```
