From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm module: Extract greeter configuration and add theme options
Date: Mon, 30 Nov 2015 17:38:46 +0000
Message-ID: <11336.c160701580@nixpkgs.nixlore.dev>
In-Reply-To: <11336@nixpkgs.nixlore.dev>
References: <11336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11336#issuecomment-160701580
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks evaluation if you don't use LightDM:

```
building the system configuration...
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘nixos-system-moritz-x230-16.03.git.0b7fd5f’ at /home/moritz/dev/nixpkgs/nixos/modules/system/activation/top-level.nix:102:7:
while evaluating the attribute ‘sources’ of the derivation ‘etc’ at /home/moritz/dev/nixpkgs/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /home/moritz/dev/nixpkgs/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute ‘source’ at /home/moritz/dev/nixpkgs/lib/attrsets.nix:154:44:
while evaluating anonymous function at /home/moritz/dev/nixpkgs/lib/modules.nix:74:45, called from /home/moritz/dev/nixpkgs/lib/attrsets.nix:154:52:
while evaluating the attribute ‘value’ at /home/moritz/dev/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `environment.etc.lightdm/lightdm-gtk-greeter.conf.source':
while evaluating the attribute ‘mergedValue’ at /home/moritz/dev/nixpkgs/lib/modules.nix:314:5:
while evaluating anonymous function at /home/moritz/dev/nixpkgs/lib/modules.nix:314:32, called from /home/moritz/dev/nixpkgs/lib/modules.nix:314:19:
while evaluating ‘check’ at /home/moritz/dev/nixpkgs/lib/types.nix:106:15, called from /home/moritz/dev/nixpkgs/lib/modules.nix:315:10:
while evaluating the attribute ‘text’ of the derivation ‘lightdm-gtk-greeter.conf’ at /home/moritz/dev/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating the attribute ‘background’ at /home/moritz/dev/nixpkgs/lib/attrsets.nix:154:44:
while evaluating anonymous function at /home/moritz/dev/nixpkgs/lib/modules.nix:74:45, called from /home/moritz/dev/nixpkgs/lib/attrsets.nix:154:52:
while evaluating the attribute ‘value’ at /home/moritz/dev/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `services.xserver.displayManager.lightdm.background':
The option `services.xserver.displayManager.lightdm.background' is used but not defined
```
