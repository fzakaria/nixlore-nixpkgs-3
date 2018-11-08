From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh does not source set-environment when run as a non-login shell
Date: Thu, 08 Nov 2018 00:53:47 +0000
Message-ID: <20548.c436833422@nixpkgs.nixlore.dev>
In-Reply-To: <20548@nixpkgs.nixlore.dev>
References: <20548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20548#issuecomment-436833422
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having this bug with `mksh`, but it's puzzling since it should be sourcing `/etc/profile` by default. Even tried symlinking `~/.profile` to `/etc/profile`. It is in the list of the system's `environment.shells`.
Here's the relevant parts of mksh's manual:
```
FILES
     ~/.mkshrc          User mkshrc profile (non-privileged interactive shells); see Startup files. The location can be changed at
                        compile time (for embedded systems); AOSP Android builds use /system/etc/mkshrc.
     ~/.profile         User profile (non-privileged login shells); see Startup files near the top of this manual.
     /etc/profile       System profile (login shells); see Startup files.
     /etc/shells        Shell database.
     /etc/suid_profile  Suid profile (privileged shells); see Startup files.
```
```
   Startup files
     For the actual location of these files, see FILES.  A login shell processes the system profile first.  A privileged shell then
     processes the suid profile.  A non-privileged login shell processes the user profile next.  A non-privileged interactive shell
     checks the value of the ENV parameter after subjecting it to parameter, command, arithmetic and tilde (‘~’) substitution; if
     unset or empty, the user mkshrc profile is processed; otherwise, if a file whose name is the substitution result exists, it is
     processed; non-existence is silently ignored.  A privileged shell then drops privileges if neither was the -p option given on
     the command line nor set during execution of the startup files.
```
