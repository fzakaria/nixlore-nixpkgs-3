From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.busybox no longer builds
Date: Sun, 18 Aug 2019 01:06:28 +0000
Message-ID: <52074.c522282017@nixpkgs.nixlore.dev>
In-Reply-To: <52074@nixpkgs.nixlore.dev>
References: <52074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52074#issuecomment-522282017
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone looking, this seems to work:
```
nix-build -E 'with import <nixos>{}; pkgs.pkgsStatic.busybox.overrideAttrs (old:{postConfigure="";})'
```
