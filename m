From: "volhovm" <volhovm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gettextWithExpat isn't compatible with git
Date: Tue, 16 Feb 2016 19:46:11 +0000
Message-ID: <13047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13047
X-GitHub-Login: volhovm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how it's possible to reproduce it:
1. Install both `gettextWithExpat` and `git` package using nix-env or
   declaration in `configuration.nix`. I've tried different git versions,
   all them work this way. Not sure about `gettextWithExpat` versions, but
   I'm using 0.19.6 with `nixos-unstable` channel on my system.
2. cd into any git repository directory
3. Run `git rebase` or `git stash` with any arguments (except options,
   `--help` works well). Git will do nothing and return code 0.

Here's an illustration of how it works:
```
[volhovm@avishai:~/code]$ mkdir testGit
[volhovm@avishai:~/code]$ cd testGit/
[volhovm@avishai:~/code/testGit]$ git init
Initialized empty Git repository in /home/volhovm/code/testGit/.git/
[volhovm@avishai:~/code/testGit]$ nix-env -q
gettext-expat-gettext-0.19.6
git-minimal-2.7.0
#other stuff
[volhovm@avishai:~/code/testGit]$ git rebase asoehuasnotuehsoathueao
[volhovm@avishai:~/code/testGit]$ echo $?
0
[volhovm@avishai:~/code/testGit]$ git stash asoehuasnoteu
[volhovm@avishai:~/code/testGit]$ echo $?
0
[volhovm@avishai:~/code/testGit]$ nix-env -e gettext-expat-gettext
uninstalling ‘gettext-expat-gettext-0.19.6’
[volhovm@avishai:~/code/testGit]$ git rebase aoeuaoeuaoe
fatal: Needed a single revision
invalid upstream aoeuaoeuaoe
[volhovm@avishai:~/code/testGit]$ echo $?
1
[volhovm@avishai:~/code/testGit]$ git stash aoeuaoeuaeo
usage: git stash list [<options>]
   or: git stash show [<stash>]
   or: git stash drop [-q|--quiet] [<stash>]
   or: git stash ( pop | apply ) [--index] [-q|--quiet] [<stash>]
   or: git stash branch <branchname> [<stash>]
   or: git stash [save [--patch] [-k|--[no-]keep-index] [-q|--quiet]
                       [-u|--include-untracked] [-a|--all] [<message>]]
   or: git stash clear
[volhovm@avishai:~/code/testGit]$ echo $?
1
```
I used strace to discover what's going on and it appeared that `git rebase aoeuaoeuaoeu` with and without `gettextWithExpat` installed gives almost identical output (differs in addresses only), except for the last ~6 lines, which are:

With `gettextExpat` installed:
```
read(4, "", 1)                          = 0
close(4)                                = 0
wait4(13438, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], 0, NULL) = 13438
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=13438,
si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
exit_group(0)                           = ?
+++ exited with 0 +++
```
Without:
```
read(4, "", 1)                          = 0
close(4)                                = 0
wait4(13271, fatal: Needed a single revision
invalid upstream aoeuaoeu
[{WIFEXITED(s) && WEXITSTATUS(s) == 1}], 0, NULL) = 13271
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=13271,
si_uid=1000, si_status=1, si_utime=0, si_stime=0} ---
exit_group(1)                           = ?
+++ exited with 1 +++
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13047
