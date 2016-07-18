From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome forces keyring ssh info into SSH_AUTH_SOCK
Date: Mon, 18 Jul 2016 19:26:19 +0000
Message-ID: <8356.c233431980@nixpkgs.nixlore.dev>
In-Reply-To: <8356@nixpkgs.nixlore.dev>
References: <8356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8356#issuecomment-233431980
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that gpg 2.1.13 changed the directory for IPC sockets, so you'd need something like this instead:

```
export SSH_AUTH_SOCK="/run/user/$UID/gnupg/S.gpg-agent.ssh"
```

https://lists.gnupg.org/pipermail/gnupg-announce/2016q2/000390.html
