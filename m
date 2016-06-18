From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome forces keyring ssh info into SSH_AUTH_SOCK
Date: Sat, 18 Jun 2016 09:59:51 +0000
Message-ID: <8356.c226933449@nixpkgs.nixlore.dev>
In-Reply-To: <8356@nixpkgs.nixlore.dev>
References: <8356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8356#issuecomment-226933449
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing this too. I want to use gpg-agent for ssh, but gnome-keyring overrides my settings.  I am trying to do what @peti suggested in c4018c0e65f825584f6154fd91b85d7ad6fe9896, and put the following lines somewhere on session startup:

```
gpg-connect-agent /bye
GPG_TTY=$(tty)
export GPG_TTY

unset SSH_AGENT_PID
export SSH_AUTH_SOCK="${HOME}/.gnupg/S.gpg-agent.ssh"
```

In particular, I'm trying to put them into `services.xserver.displayManager.sessionCommands`.  However, once I've logged in, I find that SSH_AUTH_SOCK points to `/run/user/1000/keyring/ssh` instead.

[It's possible to disable SSH support from gnome-keyring](https://wiki.gnome.org/Projects/GnomeKeyring/Ssh), which would be my preferred option. I'm going to see if I can expose this as a NixOS option.
