From: "nthorne" <nthorne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bashdb: 4.4-0.94 -> 4.4-1.0.0
Date: Sun, 04 Nov 2018 16:11:40 +0000
Message-ID: <49754.c435682559@nixpkgs.nixlore.dev>
In-Reply-To: <49754@nixpkgs.nixlore.dev>
References: <49754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49754#issuecomment-435682559
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 really? Given a file `test.sh` containing

    #!/usr/bin/env bash
    echo "One"
    echo "Two"
    echo "Three"

I get

    $ ./result/bin/bashdb test.sh
    bash debugger, bashdb, release 4.4-1.0.0

    Copyright 2002-2004, 2006-2012, 2014, 2016-2018 Rocky Bernstein
    This is free software, covered by the GNU General Public License, and you are
    welcome to change it and/or distribute copies of it under certain conditions.

    ....

    (/home/nthorne/repos/nixpkgs/pkgs/development/tools/misc/bashdb/test.sh:3):
    3:      echo "One"
    bashdb<0> n
    One
    (/home/nthorne/repos/nixpkgs/pkgs/development/tools/misc/bashdb/test.sh:4):
    4:      echo "Two"
    bashdb<1> n
    Two
    (/home/nthorne/repos/nixpkgs/pkgs/development/tools/misc/bashdb/test.sh:5):
    5:      echo "Three"
    bashdb<2> n
    Three
    (/home/nthorne/repos/nixpkgs/pkgs/development/tools/misc/bashdb/result/bin/bashdb:1):
    1:      #!/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash
    bashdb<3> q
    bashdb: That's all, folks...

so I can step through the source code as expected.
