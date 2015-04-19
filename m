From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh.listenAddresses cause an infinite recursion
Date: Sun, 19 Apr 2015 12:27:55 +0000
Message-ID: <7354.c94271278@nixpkgs.nixlore.dev>
In-Reply-To: <7354@nixpkgs.nixlore.dev>
References: <7354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7354#issuecomment-94271278
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got an "infinite recursion encountered" error after trying to upgrade to nixos-15.05pre60707.4e51a46 but it was caused by the following entry in my hardware-configuration.nix:
```
require = [
  "${modulesPath}/installer/scan/not-detected.nix"
];
```
This was fixed by changing it to:
```
imports = [
  <nixpkgs/nixos/modules/installer/scan/not-detected.nix>
];
```
I have no idea if this is related, but perhaps someone else runs into this too.
