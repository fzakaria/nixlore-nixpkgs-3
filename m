From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-users-groups.pl is broken when running NixOS tests interactively
Date: Mon, 16 Mar 2020 18:52:43 +0000
Message-ID: <69365.c599704810@nixpkgs.nixlore.dev>
In-Reply-To: <69365@nixpkgs.nixlore.dev>
References: <69365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69365#issuecomment-599704810
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess by:

> now look at the logs


you mean the following output:
```
machine# [    2.012985] booting system configuration /nix/store/acgd55nw611ds1h0mw2i13issb230ir7-nixos-st
machine# running activation script...
machine# malformed JSON string, neither array, object, number, string or atom, at character offset 0 (be.
machine# Activation script snippet 'users' failed (2)
machine# setting up /etc...
machine# removing obsolete file ‘/etc/’...
machine# error: cannot figure out user name
machine# Activation script snippet 'nix' failed (1)
machine# chown: invalid user: 'root:root'
machine# Activation script snippet 'var' failed (1)
machine# chown: invalid user: 'root.messagebus'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.root'
machine# chown: invalid user: 'root.nogroup'
machine# Activation script snippet 'wrappers' failed (1)
machine# error: cannot figure out user name
machine# starting systemd...
```
Is that right?

Also,
> `0   0 665 /var/lib/nixos/uid-map`

means that the files is 665 bytes in size. 

When running `print($machine->succeed("wc /var/lib/nixos/uid-map && hexdump -C /var/lib/nixos/uid-map"))` I get:

```
  0   0 665 /var/lib/nixos/uid-map
00000000  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
*
00000290  00 00 00 00 00 00 00 00  00                       |.........|
```
