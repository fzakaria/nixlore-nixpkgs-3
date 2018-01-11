From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.grub.configurationName unused?
Date: Thu, 11 Jan 2018 13:55:40 +0000
Message-ID: <15416.c356940580@nixpkgs.nixlore.dev>
In-Reply-To: <15416@nixpkgs.nixlore.dev>
References: <15416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15416#issuecomment-356940580
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just realized that this is still the case in NixOS 17.09.

AFAIU, `configurationName` is referenced in `nixos/modules/system/activation/top-level.nix` only. The script that generates the grub menu entries is `nixos/modules/system/boot/loader/grub/install-grub.pl` where `"NixOS - Default"` is hardcoded.

I am not sure about the current use of `configurationName`, but it seems that the following change in the Perl script may work (disclaimer: I'm not familiar with Perl)

```perl
my $configurationName = get("configurationName") or "NixOS - Default";

# and then

addEntry($configurationName, $defaultConfig);
```
