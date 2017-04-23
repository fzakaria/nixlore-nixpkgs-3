From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PATH not set in mksh (or sh) over non-interactive SSH connection
Date: Sun, 23 Apr 2017 18:42:32 +0000
Message-ID: <25100.c296476485@nixpkgs.nixlore.dev>
In-Reply-To: <25100@nixpkgs.nixlore.dev>
References: <25100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25100#issuecomment-296476485
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shell set for the user will be always used by sshd. This is how restricted git shells works for instance.
By default most shells only source `/etc/profile` is only sourced if the shell is a so called login shell, which is a subset of an interactive shell session. This is the case if ssh is called without a command otherwise they will be started non-interactively and behave different. Note that also not sshd sets the PATH, but the shell itself. The reason that zsh/bash set the PATH accordingly is that they also always source `/etc/bashrc` and `/etc/zshenv` even when they are not started as login shells (these files also source /etc/profile accordingly).
mksh does not implement something similar so the only workaround is doing something like:

```nix
shell = "/path/to/wrapper-script";
```

```sh
#!/bin/sh
# /path/to/wrapper-script
. /etc/profile
exec /run/current-system/sw/bin/mksh "$@"
```
