From: "rqcy" <rqcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PATH not set in mksh (or sh) over non-interactive SSH connection
Date: Sun, 23 Apr 2017 12:58:08 +0000
Message-ID: <25100.c296441626@nixpkgs.nixlore.dev>
In-Reply-To: <25100@nixpkgs.nixlore.dev>
References: <25100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25100#issuecomment-296441626
X-GitHub-Login: rqcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While bash will source `/etc/bashrc` and zsh will source `/etc/zshenv`
> in non-interactive shells, there is no equivalent in `mksh`. You will
> need to invent your own wrapper command around `mksh` to source
> `/etc/profile` or make mksh a login shell.

1. If I understand correctly, mksh is set as the login shell by setting
`users.users.<name?>.shell = "/run/current-system/sw/bin/mksh"`.  Right?

2. I think, I have made some mistakes in the original description of the
problem.  It seems that when I do:

    $ ssh nixhost command

then no shell is actually started.  man ssh seems to confirm that: `If
command is specified, it is executed on the remote host instead of a
login shell.` (I have originally thought that in such case
non-interactive shell is started and `command` is executed.)

So the issue is that with a users having bash or zsh as default login
shells, sshd sets the PATH correctly, but when the default shells are sh
or mksh.

Where/when does sshd source /etc/profile and why is it shell dependent?

Cheers,
Adam
