From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update default version of gnupg to 2.1.x
Date: Tue, 22 Mar 2016 15:11:18 +0000
Message-ID: <14012.c199858858@nixpkgs.nixlore.dev>
In-Reply-To: <14012@nixpkgs.nixlore.dev>
References: <14012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14012#issuecomment-199858858
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I just added

```
gpg-connect-agent /bye
GPG_TTY=$(tty)
export GPG_TTY
unset SSH_AGENT_PID
export SSH_AUTH_SOCK="${HOME}/.gnupg/S.gpg-agent.ssh"
```

to my `~/.xsession` file, which has the advantage that it works fine on non-NixOS machines, too. I still think that that the systemd configuration can be very useful, though.
