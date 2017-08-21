From: "dpino" <dpino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ruby built
Date: Mon, 21 Aug 2017 09:09:15 +0000
Message-ID: <28083.c323689682@nixpkgs.nixlore.dev>
In-Reply-To: <28083@nixpkgs.nixlore.dev>
References: <28083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28083#issuecomment-323689682
X-GitHub-Login: dpino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I couldn't reply earlier, I was on holidays last week.

More info about the issue:

If I check v16.09 of nixpkgs, the command works fine:
```bash
$ git co 16.09 -b v16.09
$ git log -1
commit f22817d8d2bc17d2bcdb8ac4308a4bce6f5d1d2b
Author: Susan Potter <me@susanpotter.net>
Date:   Sat Oct 1 14:45:22 2016 -0500

    kibana: fix 4.6.0 for i686

    (cherry picked from commit c3e57f3095d3c5e4631a5978702226ee2b6bd8cd)
$ nix-build -A ruby
/nix/store/g2yx0xc7phhx9ldzj7hasbglrdq8xxs9-ruby-2.3.1-p0
```
If I check v17.03 of nixpkgs, I can reproduce the issue:
```bash
$ git co 17.03 -b v17.03
Switched to branch 'v17.03'
Your branch is behind 'origin/release-17.03' by 884 commits, and can be fast-forwarded.
  (use "git pull" to update your local branch)
$ git log -1
commit 7dcd3c471f7b2b69135ff93696ff4bf62ee71fb7
Merge: e4b0992 05a2866
Author: Domen Kožar <domen@dev.si>
Date:   Tue Mar 28 16:06:57 2017 +0200

    Merge branch 'staging-17.03' into release-17.03
$ nix-build -A ruby
error: cannot coerce a set to a string, at /home/dpino/workspace/nixpkgs/pkgs/development/interpreters/ruby/default.nix:57:17
```
If I switch to 17.03 and pull, I can reproduce the issue too:
```
$ git log -1
commit f4c3bdc1dfdc2418b7b9f908cb254e9fdd883b44
Author: Vladimír Čunát <vcunat@gmail.com>
Date:   Sun Aug 20 13:26:07 2017 +0200

    Merge #28346: readline: bugfix 7.0 -> 7.0.3

    (cherry picked from commit 6c3513b4c0f8722970f12f899135a791a79c4dba)
    They are three simple bugfixes; only bashInteractive uses readline-7;
    (at least) one of the bugs manifests in 17.03.
$ nix-build -A ruby
error: cannot coerce a set to a string, at /home/dpino/workspace/nixpkgs/pkgs/development/interpreters/ruby/default.nix:57:17
```
Originally my motivation for "fixing" this issue was that when update the nixos channel from 16.09 to 17.03, if I searched for a package (any package), I got the error stated above.

I've tried now to switch to 17.03 from 16.09 and search for a package, and it works fine.
```bash
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-17.03
$ nix-env -qaP '.*tcpdump.*'
nixos-16.09.tcpdump  tcpdump-4.9.0
```
I hope this info can shed some light.
