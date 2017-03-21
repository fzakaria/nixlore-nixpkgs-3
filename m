From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When and why did NixOS stop keeping the booted-system bootable?
Date: Tue, 21 Mar 2017 11:55:41 +0000
Message-ID: <24158.c288056292@nixpkgs.nixlore.dev>
In-Reply-To: <24158@nixpkgs.nixlore.dev>
References: <24158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24158#issuecomment-288056292
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What makes you think the boot system is now garbage collected? It's still a GC root as far as I can tell:
```
$ nix-store --gc --print-roots
...
/run/booted-system -> /nix/store/6q49p3scv0nl859p8yswil2sywgfamnc-nixos-system-hagbard-16.09.1803.40de598
/run/current-system -> /nix/store/6q49p3scv0nl859p8yswil2sywgfamnc-nixos-system-hagbard-16.09.1803.40de598
```
