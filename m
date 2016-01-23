From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not gpg-sign git commits as git doesn't find `gpg`
Date: Sat, 23 Jan 2016 19:22:58 +0000
Message-ID: <12551.c174213976@nixpkgs.nixlore.dev>
In-Reply-To: <12551@nixpkgs.nixlore.dev>
References: <12551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12551#issuecomment-174213976
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` bash
$ ls -l `which gpg` `which gpg2`                                                                                                                                                                       │ <<~ [0] [20:18]
which: no gpg in (/home/m/bin:/var/setuid-wrappers:/home/m/.nix-profile/bin:/home/m/.nix-profile/sbin:/home/m/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec:/home/m/archive/bin)
lrwxrwxrwx 1 root nixbld 65  1. Jan 1970  /run/current-system/sw/bin/gpg2 -> /nix/store/6g0l061fryn7gkyyjf7wx58x7427d2w3-gnupg-2.1.10/bin/gpg2
```
with `gnupg1compat`:
``` bash
$ ls -l `which gpg` `which gpg2` 
lrwxrwxrwx 1 root root  4  1. Jan 1970  /nix/store/db1dfv1v1scdsvwdlxq69wxwflpa5586-gnupg1compat-0/bin/gpg -> gpg2
lrwxrwxrwx 1 root root 65  1. Jan 1970  /nix/store/db1dfv1v1scdsvwdlxq69wxwflpa5586-gnupg1compat-0/bin/gpg2 -> /nix/store/662jlwbd50dn5nc6p0yiz6lyqx0dkys7-gnupg-2.0.29/bin/gpg2
```
