From: "holstgr-kaust" <holstgr-kaust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch on LiveCD needs CI
Date: Sat, 28 Nov 2015 12:58:29 +0000
Message-ID: <11091.c160292194@nixpkgs.nixlore.dev>
In-Reply-To: <11091@nixpkgs.nixlore.dev>
References: <11091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11091#issuecomment-160292194
X-GitHub-Login: holstgr-kaust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to add my 'me too' to this issue.  In my case it is a NixOS 14.12.885.b373bf9 (Caterpillar) installation into Virtual Box.  I followed the instructions in the manual:

```
sudo nix-channel --add https://nixos.org/channels/nixos-15.09 nixos
sudo nixos-rebuild switch --upgrade
```

But I got the 'ln: failed to create symbolic link' issue shown here.  Now, when I do a 'sudo nixos-rebuild build --upgrade' I get the error along with the following (reduced) output:

```
> sudo nixos-rebuild build --upgrade
downloading Nix expressions from ‘https://nixos.org/releases/nixos/15.09/nixos-15.09.706.45128de//nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                             Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/zlq9ipfm40mbpaqrx0x9d2i97207crmw-nixos-15.09.706.45128de.drv
  /nix/store/i4hscwn4rmwly2bj6xl9p9sb8zv6khdk-local-cmds.drv
  /nix/store/b70bbsaxid3qn5q1000p22m74saqamas-stage-2-init.sh.drv
  /nix/store/33907gdv6y921pq4lrf8z2gqnsprpkb3-nixos-15.09.706.45128de.drv
building path(s) ‘/nix/store/g1xbpwkc7agbfkcvs3fbz8rqwcsn4zk7-nixos-15.09.706.45128de’
ln: failed to create symbolic link '/nix/store/g1xbpwkc7agbfkcvs3fbz8rqwcsn4zk7-nixos-15.09.706.45128de/nixos/nixpkgs/.': File exists
builder for ‘/nix/store/zlq9ipfm40mbpaqrx0x9d2i97207crmw-nixos-15.09.706.45128de.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/i4hscwn4rmwly2bj6xl9p9sb8zv6khdk-local-cmds.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/b70bbsaxid3qn5q1000p22m74saqamas-stage-2-init.sh.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/33907gdv6y921pq4lrf8z2gqnsprpkb3-nixos-15.09.706.45128de.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/33907gdv6y921pq4lrf8z2gqnsprpkb3-nixos-15.09.706.45128de.drv’ failed
```

After this error I see this *.lock files in /nix/store:

```
[demo@nixos:/nix/store]$ ls -al *.lock
-rw------- 1 root root 0 Nov 14 15:05 g1xbpwkc7agbfkcvs3fbz8rqwcsn4zk7-nixos-15.09.706.45128de.lock
```

And I see the following files in '/nix/store/g1xbpwkc7agbfkcvs3fbz8rqwcsn4zk7-nixos-15.09.706.45128de/nixos/nixpkgs':

```
[demo@nixos:/nix/store/g1xbpwkc7agbfkcvs3fbz8rqwcsn4zk7-nixos-15.09.706.45128de/nixos/nixpkgs]$ ls -al
total 3908
drwxr-xr-x  7 nixbld1 nixbld    4096 Jan  1  1970 .
drwxr-xr-x  3 nixbld1 nixbld    4096 Nov 28 15:21 ..
-rw-r--r--  1 nixbld1 nixbld     599 Jan  1  1970 CONTRIBUTING.md
-rw-r--r--  1 nixbld1 nixbld    1650 Jan  1  1970 COPYING
-rw-r--r--  1 nixbld1 nixbld     352 Jan  1  1970 default.nix
drwxr-xr-x  3 nixbld1 nixbld    4096 Jan  1  1970 doc
-rw-r--r--  1 nixbld1 nixbld      40 Jan  1  1970 .git-revision
drwxr-xr-x  3 nixbld1 nixbld    4096 Jan  1  1970 lib
drwxr-xr-x  4 nixbld1 nixbld    4096 Jan  1  1970 maintainers
drwxr-xr-x  7 nixbld1 nixbld    4096 Jan  1  1970 nixos
lrwxrwxrwx  1 nixbld1 nixbld       1 Jan  1  1970 nixpkgs -> .
drwxr-xr-x 16 nixbld1 nixbld    4096 Jan  1  1970 pkgs
-rw-r--r--  1 nixbld1 nixbld 3935232 Jan  1  1970 programs.sqlite
-rw-r--r--  1 nixbld1 nixbld    2412 Jan  1  1970 README.md
-rw-r--r--  1 nixbld1 nixbld      13 Jan  1  1970 svn-revision
-rw-r--r--  1 nixbld1 nixbld     231 Jan  1  1970 .travis.yml
-rw-r--r--  1 nixbld1 nixbld       5 Jan  1  1970 .version
-rw-r--r--  1 nixbld1 nixbld      12 Jan  1  1970 .version-suffix
```

If there is any additional info that would help debug this issue, let me know. (note: --show-trace doesn't seem to provide any additional debugging output)
