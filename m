From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Sun, 29 Nov 2020 00:51:26 +0000
Message-ID: <35464.c735311770@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-735311770
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I meant something like this `strace gpg --full-generate-key 2>log`. 
gpg should try to contact the agent (just after confirming the key info), around the same time, in the `log` file you should see:
```strace
getuid()                                = 1000
stat("/run/user/1000/gnupg/S.gpg-agent", {st_mode=S_IFSOCK|0600, st_size=0, ...}) = 0
socket(AF_UNIX, SOCK_STREAM, 0)         = 4
stat("/run/user/1000/gnupg/S.gpg-agent", {st_mode=S_IFSOCK|0600, st_size=0, ...}) = 0
connect(4, {sa_family=AF_UNIX, sun_path="/run/user/1000/gnupg/S.gpg-agent"}, 34) = 0
read(4, "OK Pleased to meet you, process "..., 1002) = 37
write(4, "RESET", 5)                    = 5
write(4, "\n", 1)                       = 1
read(4, "OK\n", 1002)                   = 3
write(4, "OPTION ttyname=/dev/tty1", 24) = 24
write(4, "\n", 1)                       = 1
read(4, "OK\n", 1002)                   = 3
write(4, "OPTION ttytype=rxvt-256color", 28) = 28
write(4, "\n", 1)                       = 1
read(4, "OK\n", 1002)                   = 3
write(4, "OPTION lc-ctype=en_GB.UTF-8", 27) = 27
write(4, "\n", 1)                       = 1
read(4, "OK\n", 1002)                   = 3
write(4, "OPTION lc-messages=en_GB.UTF-8", 30) = 30
write(4, "\n", 1)                       = 1
read(4, "OK\n", 1002)                   = 3
write(4, "GETINFO version", 15)         = 15
write(4, "\n", 1)                       = 1
read(4, "D 2.2.23\nOK\n", 1002)         = 12
write(4, "OPTION allow-pinentry-notify", 28) = 28
write(4, "\n", 1)                       = 1
read(4, "OK\n", 1002)                   = 3
write(4, "OPTION agent-awareness=2.1.0", 28) = 28
write(4, "\n", 1)                       = 1
read(4, "OK\n", 1002)                   = 3
```
In your case, it should try to connect to the socket `/run/user/1002/gnupg/S.gpg-agent`.
