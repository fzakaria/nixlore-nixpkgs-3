From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quote paths in makeWrapper
Date: Mon, 20 Mar 2017 12:35:55 +0000
Message-ID: <23511.c287746703@nixpkgs.nixlore.dev>
In-Reply-To: <23511@nixpkgs.nixlore.dev>
References: <23511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23511#issuecomment-287746703
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit broke firewall test and consequently blocks nixos-unstable*.  I've got no idea why ATM (bisected).  They fail with:
```
starting VDE switch for network 1
running the VM test script
error: Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 1.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 4.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 5.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 9.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 16.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 17.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 20.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 24.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 1.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 4.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 5.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 9.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 16.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 17.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 20.
Global symbol "$walled" requires explicit package name (did you forget to declare "my $walled"?) at (eval 15) line 24.
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
```
