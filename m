From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Fri, 20 Mar 2020 17:44:47 +0000
Message-ID: <50455.c601830629@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-601830629
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this behavior:

At a tty, after a new install. SSH_AUTH_SOCK is set:

```
echo $SSH_AUTH_SOCK
/run/user/1000/ssh-agent
```

but the socket isn't there:

```
$ ls /run/user/1000
gnupg pulse systemd
```
It appears after a reboot:

```
$ ls /run/user/1000/
gnupg pulse ssh-agent systemd
```
