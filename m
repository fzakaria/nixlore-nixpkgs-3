From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running LXD > 2.3 on NixOS
Date: Sun, 06 Aug 2017 08:53:27 +0000
Message-ID: <27967.c320494305@nixpkgs.nixlore.dev>
In-Reply-To: <27967@nixpkgs.nixlore.dev>
References: <27967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27967#issuecomment-320494305
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lxc network list` gives me
```
+-----------+----------+---------+-------------+---------+                                             
|   NAME    |   TYPE   | MANAGED | DESCRIPTION | USED BY |                                             
+-----------+----------+---------+-------------+---------+
| docker0   | bridge   | NO      |             | 0       |
+-----------+----------+---------+-------------+---------+
| enp0s31f6 | physical | NO      |             | 0       |
+-----------+----------+---------+-------------+---------+
| lxdbr0    | bridge   | YES     |             | 5       |
+-----------+----------+---------+-------------+---------+
| virbr0    | bridge   | NO      |             | 0       |                                             
+-----------+----------+---------+-------------+---------+                                             
| wlp3s0    | physical | NO      |             | 0       |                                             
+-----------+----------+---------+-------------+---------+
```
Judging from my configuration.nix, I don't have a bridge explicitly set up,
so I think (but I'm far from sure) that `lxd init` with appropriate answers sets up lxdbr0 for you.
BTW, if you're in the 'lxd' user group, I don't think you should be executing `lxc` as root.

This really should all be handled in a module as https://github.com/NixOS/nixpkgs/issues/25280#issuecomment-316788053 ,
but in the meantime, hope this helps ;)
