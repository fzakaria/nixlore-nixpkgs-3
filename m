From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: nvidia drivers do not build
Date: Tue, 12 Sep 2017 09:03:01 +0000
Message-ID: <23219.c328790304@nixpkgs.nixlore.dev>
In-Reply-To: <23219@nixpkgs.nixlore.dev>
References: <23219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23219#issuecomment-328790304
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bruinxiong: I tried building `cudatoolkit8` on some nixpkgs versions, without such a problem.  The real kernel you run shouldn't make a difference for the build AFAIK;  I suspect some impurity is leaking due to you not using sandboxing.  I would try that in your place, even though it's slightly harder to set up on non-nixos.

Working lines in `/etc/nix/nix.conf` may look like
```
build-use-sandbox = true
build-sandbox-paths =  /bin/sh=/nix/store/h6nsi6jms2lamlsycc8xlm69arp3bdl7-bash-4.4-p12/bin/bash /nix/store/h6nsi6jms2lamlsycc8xlm69arp3bdl7-bash-4.4-p12 /nix/store/y5ycmvacbhlrk4521hg3x04il2jbgnb3-glibc-2.25-49
```
but you need to use some versions that you have &ndash; e.g. just build bash and glibc to see the paths...
