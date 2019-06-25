From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapTools.makeSnap: init
Date: Tue, 25 Jun 2019 14:57:23 +0000
Message-ID: <63457.c505483281@nixpkgs.nixlore.dev>
In-Reply-To: <63457@nixpkgs.nixlore.dev>
References: <63457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63457#issuecomment-505483281
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experienced issues in manual review when I had coreutils added into the path of a script:
```
Feedback for version bh9l2dnzvjrkf4lvwrhs2prwhsw78192 (12) upload of jormungandr.

$ snap-review ./ea3h8Lw22pDjjwr4fIOofgj58AnWkwSL_12.snap 
Errors
------
 - lint-snap-v2:external_symlinks
        package contains external symlinks: nix/store/zh1q7yvyaxlcmj3n6g0rrdaq0v73pp90-linux-pam-1.3.1/bin/unix_chkpwd
./ea3h8Lw22pDjjwr4fIOofgj58AnWkwSL_12.snap: FAIL

This error is real:

$ ls -l nix/store/zh1q7yvyaxlcmj3n6g0rrdaq0v73pp90-linux-pam-1.3.1/bin/unix_chkpwd
lrwxrwxrwx 1 jamie jamie 29 Dec 31  1969 nix/store/zh1q7yvyaxlcmj3n6g0rrdaq0v73pp90-linux-pam-1.3.1/bin/unix_chkpwd -> /run/wrappers/bin/unix_chkpwd

/run/wrappers/bin/unix_chkpwd isn't guaranteed to exist out side of the snap (and indeed doesn't in, for example, Ubuntu.
```

Derivation of script is here: https://github.com/input-output-hk/jormungandr-nix/blob/master/default.nix#L136

and building snappy package is here: https://github.com/input-output-hk/jormungandr-nix/blob/master/linux/default.nix
