From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome forces keyring ssh info into SSH_AUTH_SOCK
Date: Sat, 18 Jun 2016 13:48:52 +0000
Message-ID: <8356.c226943467@nixpkgs.nixlore.dev>
In-Reply-To: <8356@nixpkgs.nixlore.dev>
References: <8356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8356#issuecomment-226943467
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it helps to move the commands 

```
GPG_TTY=$(tty)
export GPG_TTY
unset SSH_AGENT_PID
export SSH_AUTH_SOCK="${HOME}/.gnupg/S.gpg-agent.ssh"
```

into `~/.bashrc` instead?
