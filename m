From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slim: Blank screen after logging in and out twice
Date: Thu, 25 Apr 2013 02:15:38 +0000
Message-ID: <483.c16985200@nixpkgs.nixlore.dev>
In-Reply-To: <483@nixpkgs.nixlore.dev>
References: <483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483#issuecomment-16985200
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also happens in qemu.  Anyone should be able to reproduce this:
- configuration.nix should be: {config, pkgs, ...}:{ services.xserver.enable = true; }
- nixos-rebuild build-vm; ./result/bin/run-nixos-vm
- Log in as root, log out, log in again, log out again.

Result: slim hangs using 100% CPU.  I tested this twice.
