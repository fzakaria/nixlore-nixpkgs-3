From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: bump version and limit platforms
Date: Wed, 23 May 2018 19:21:32 +0000
Message-ID: <40902.c391466434@nixpkgs.nixlore.dev>
In-Reply-To: <40902@nixpkgs.nixlore.dev>
References: <40902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40902#issuecomment-391466434
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@krytarowski So it's more of a port of NetBSD userland to Nix. Certain command line tools like ```getent``` and ```getconf``` can be compiled to work on any Nix platform with the help of nbcompat.

Job: https://hydra.nixos.org/job/nixpkgs/trunk/netbsd.getent.x86_64-linux

The main use case right now is when you want to use Musl as your libc (glibc provides getent & getconf on Linux systems currently). Eventually I want to work towards building the whole NetBSD kernel & use it as a drop-in for a NixOS system kind of like how GNU/kfreebsd works. This is a ways off though.

As far as ports of Nix to NetBSD, you can most likely use it right now with the "native" stdenv: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/native/default.nix. It would be nice to have a "pure" stdenv for NetBSD but I haven't looked into it yet.
