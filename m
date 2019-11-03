From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Sun, 03 Nov 2019 00:49:59 +0000
Message-ID: <72597.c549094503@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549094503
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see in strace the socket being touched

Apparently, the socket is a different from the systemd one, which should be `/run/user/1000/gnupg/S.gpg-agent`.

After a closer inspection of the strace output, connection to `/run/user/1000/gnupg/d.jqwquw8s9twbbk9ds3oi4ice/S.gpg-agent` is first tried, and when that fails, an agent is spawned, which then creates the wrong socket.

```
connect(3, {sa_family=AF_UNIX, sun_path="/run/user/1000/gnupg/d.jqwquw8s9twbbk9ds3oi4ice/S.gpg-agent"}, 61) = -1 ENOENT (No such file or directory)
…
[pid 27105] execve("/nix/store/crscs7zndgn64kin4s4mknsf6ya46mp2-gnupg-2.2.17/bin/gpg-agent", ["gpg-agent", "--homedir", "/home/jtojnar/.config/gnupg", "--use-standard-socket", "--daemon"], 0x7ffea3771f48 /* 89 vars */) = 0
…

```
