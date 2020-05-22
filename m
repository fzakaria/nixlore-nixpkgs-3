From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] tree-wide: use systemctl of running system
Date: Fri, 22 May 2020 11:42:05 +0000
Message-ID: <88492.c632649122@nixpkgs.nixlore.dev>
In-Reply-To: <88492@nixpkgs.nixlore.dev>
References: <88492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88492#issuecomment-632649122
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this blocks both channels now.  There are some checks:
```
Checking that all programs called by absolute paths in udev rules exist... FAIL
/run/current-system/systemd/bin/systemctl is called in udev rules but is not executable or does not exist
```
I used
```bash
nix build -f nixos/release-small.nix nixos.tests.boot.biosCdrom.x86_64-linux
```
to bisect to 19559821.
