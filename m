From: "wadells" <wadells@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A question about kernel module configs and it not being found on Live CD
Date: Sun, 27 Dec 2015 02:41:16 +0000
Message-ID: <10912.c167375969@nixpkgs.nixlore.dev>
In-Reply-To: <10912@nixpkgs.nixlore.dev>
References: <10912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10912#issuecomment-167375969
X-GitHub-Login: wadells
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across the error @CMCDragonkai mentioned when auditing the systemd journal to make sure I understood all the >= err severity entries in systemd's journal on my new nixos system.

Here's some history I dug up while investigating:

@edolstra enabled the configs module by default for all nixos systems 2014-05 here: https://github.com/NixOS/nixpkgs/commit/6572708d3914a07a1c58f6162b999925ee3d695e

@dezgeg set `IKCONFIGS y` to always be part of the common kernel build config here in 2015-06:  https://github.com/NixOS/nixpkgs/commit/6be70d17c0f43368b008f54e3c3f2aa093249e63

It's pretty apparent we don't need both of these.  If the approach is gonna be to build IKCONFIG not as a module we should remove it from `boot.kernelModules`.

The alternative would be in top-level/platforms.nix to setup `IKCONFIG m` for arm platforms in `kernelExtraConfig`.  This is an alternative approach to @dezgeg's change (see discussion in #8173) that gets `/proc/config.gz` available on the platforms he cares about.  This would go with the philosophy of keeping the kernel more modular and give users the option to add `boot.blacklistedKernelModules = [ "configs" ];` to their machine's configuration.nix if they really didn't want the functionality.

Honestly I'd prefer the latter, as it gives the user a bit more control.
