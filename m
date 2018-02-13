From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 14:20:10 +0000
Message-ID: <34916.c365280095@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365280095
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still don't get why previous "fix" (`unset CONFIG_SHELL`) worked
See https://git.tukaani.org/?p=xz.git;a=blob;f=m4/posix-shell.m4;h=4c56193c1571dbf86074727a933b44c739bf70b7;hb=HEAD#l46
```
  45      for gl_cv_posix_shell in \
  46          "$CONFIG_SHELL" "$SHELL" /bin/sh /bin/bash /bin/ksh /bin/sh5 no; do
  47        case $gl_cv_posix_shell in
  48          /*)
  49            "$gl_cv_posix_shell" -c "$gl_test_posix_shell_script" 2>/dev/null \
  50              && break;;
  51        esac
  52      done])
  53 
  54   if test "$gl_cv_posix_shell" != no; then
  55     POSIX_SHELL=$gl_cv_posix_shell
  56     PREFERABLY_POSIX_SHELL=$POSIX_SHELL
  57   else
  58     POSIX_SHELL=
  59     PREFERABLY_POSIX_SHELL=/bin/sh
  60   fi
```
CONFIG_SHELL unset, but SHELL is not. Why doesn't it influence build result? Probably because when `sandbox` disabled, SHELL is set to /bin/sh (impure), but in sandbox it is set to some bash.
