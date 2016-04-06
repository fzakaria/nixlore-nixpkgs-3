From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Subversion perl bindings have no RPATH to find libapr-1.so.0
Date: Wed, 06 Apr 2016 12:22:21 +0000
Message-ID: <14495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14495
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When `git-svn` is installed with `nix-env -iA nixos.gitSVN`, `git-svn` works fine. When `git-svn` is installed with `nix-env -f /tmp/system.nix --install --remove-all`, then `git-svn` prints an error message.

When installing with `nix-env -iA`, I get this log:
```
$ nix-env -iA nixos.gitSVN
replacing old ‘git-with-svn-2.8.0’
installing ‘git-with-svn-2.6.3’
```
So, it might be that git-with-svn-2.6.3 is fine but not `git-with-svn-2.8.0`.
### Steps to reproduce
```
$ nix-env -iA nixos.gitSVN
$ git svn clone http://svn.apache.org/repos/asf/subversion/trunk
Initialized empty Git repository in /tmp/trunk/.git/
$ rm -rf trunk
$ cat /tmp/system.nix 
with (import <nixpkgs> {}); {inherit gitSVN;}
$ nix-env -f /tmp/system.nix --install --remove-all
$ git svn clone http://svn.apache.org/repos/asf/subversion/trunk
Can't load '/nix/store/5k75ksar1mf37gqa1rdwxn04b5w47k09-subversion-1.9.3/lib/perl5/site_perl/5.22.1/x86_64-linux-thread-multi/auto/SVN/_Core/_Core.so' for module SVN::_Core: libapr-1.so.0: cannot open shared object file: No such file or directory at /nix/store/0vmf0vmzbgj1yfwy2j28jp3fysavmqvf-perl-5.22.1/lib/perl5/5.22.1/x86_64-linux-thread-multi/DynaLoader.pm line 193.
 at /nix/store/5k75ksar1mf37gqa1rdwxn04b5w47k09-subversion-1.9.3/lib/perl5/site_perl/5.22.1/x86_64-linux-thread-multi/SVN/Base.pm line 59.
BEGIN failed--compilation aborted at /nix/store/5k75ksar1mf37gqa1rdwxn04b5w47k09-subversion-1.9.3/lib/perl5/site_perl/5.22.1/x86_64-linux-thread-multi/SVN/Core.pm line 5.
Compilation failed in require at /nix/store/6wic6ifyps5y98fdbyaaqbac8i6mr4rc-git-2.8.0/lib/perl5/site_perl/5.22.1/Git/SVN/Utils.pm line 6.
BEGIN failed--compilation aborted at /nix/store/6wic6ifyps5y98fdbyaaqbac8i6mr4rc-git-2.8.0/lib/perl5/site_perl/5.22.1/Git/SVN/Utils.pm line 6.
Compilation failed in require at /nix/store/6wic6ifyps5y98fdbyaaqbac8i6mr4rc-git-2.8.0/lib/perl5/site_perl/5.22.1/Git/SVN.pm line 32.
BEGIN failed--compilation aborted at /nix/store/6wic6ifyps5y98fdbyaaqbac8i6mr4rc-git-2.8.0/lib/perl5/site_perl/5.22.1/Git/SVN.pm line 32.
Compilation failed in require at /nix/store/6wic6ifyps5y98fdbyaaqbac8i6mr4rc-git-2.8.0/libexec/git-core/.git-svn-wrapped line 21.
BEGIN failed--compilation aborted at /nix/store/6wic6ifyps5y98fdbyaaqbac8i6mr4rc-git-2.8.0/libexec/git-core/.git-svn-wrapped line 21.
```
## Technical details
- System: NixOS: `nixos-version` = `16.09.git.cb44efc` (`channels/nixos-unstable-small`)
- Nix: `nix-env --version` = `1.11.2`
- Nixpkgs version: `16.09.git.cb44efc` (`channels/nixos-unstable-small`)

/cc @peti @the-kenny @wmertens

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14495
