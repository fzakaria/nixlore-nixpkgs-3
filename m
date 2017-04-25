From: "rqcy" <rqcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PATH not set in mksh (or sh) over non-interactive SSH connection
Date: Tue, 25 Apr 2017 12:32:48 +0000
Message-ID: <25100.c297015327@nixpkgs.nixlore.dev>
In-Reply-To: <25100@nixpkgs.nixlore.dev>
References: <25100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25100#issuecomment-297015327
X-GitHub-Login: rqcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The shell set for the user will be always used by sshd. This is how
> restricted git shells works for instance.  By default most shells only
> source `/etc/profile` is only sourced if the shell is a so called
> login shell, which is a subset of an interactive shell session. This
> is the case if ssh is called without a command. Note that also not
> sshd sets the PATH, but the shell itself. The reason that zsh/bash set
> the PATH accordingly is that they also always source `/etc/bashrc` and
> `/etc/zshenv` even when they are not started as login shells (these
> files also source /etc/profile accordingly).  mksh does not implement
> something similar so the only workaround is doing something like:
>
> ```
> shell = "/path/to/wrapper-script"
> ```
>
> ```
> #!/bin/sh
> # /path/to/wrapper-script
> . /etc/profile
> exec /run/current-system/sw/bin/mksh "$@"
> ```

Thanks for the workaround, but it feels really "hacky."  Another
possibility (also just a workaround) is to enable PermitUserEnvironment
in sshd_config and set PATH in ~/.ssh/environment.

I want to stress out, that there's the same issue when /bin/sh is set as
the default shell!

Furthermore, man bash says that /etc/profile is executed for login
shells and sourcing it does not seem right, because then it's also
executed for non-login shells.  It looks that sourcing /etc/profile from
/etc/bashrc covers some deeper problem.  Debian does it the other way
around: /etc/bashrc is sourced from /etc/profile.

I would really like to say where the problem lies, but don't have enough
knowledge of sshd and shells.  I only see that there are some
inconsistencies and setting /bin/sh as the default shell makes `git
pull` unusable (which should not be the case).

Cheers,
Adam

PS what do you think about re-opening the issue (as it's not really
fixed) or discussing it further elsewhere (mailing list?) with other
devs?
