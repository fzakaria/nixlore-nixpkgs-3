From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing grub1 installer tests block channel update
Date: Wed, 17 Jun 2015 18:56:57 +0000
Message-ID: <8355.c112913617@nixpkgs.nixlore.dev>
In-Reply-To: <8355@nixpkgs.nixlore.dev>
References: <8355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8355#issuecomment-112913617
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed so grub1 installs and is booting but the installer tests are
overall still failing due to nix-env -I coreutils hitting some poorly
constructed expressions.

On Wed, Jun 17, 2015, 06:51 Eelco Dolstra notifications@github.com wrote:

> I actually also broke something in the GRUB 1 test, but that's fixed now (
> f93d842
> https://github.com/NixOS/nixpkgs/commit/f93d8425c3897467798742d5f9ba871dca4a8e47).
> Now it's failing again on @wkennington https://github.com/wkennington's
> changes:
> 
> machine# finalising the installation...
> machine# updating GRUB 1 menu...
> machine# installing the GRUB 1 boot loader on /dev/sda...
> machine# Unrecognized option `--boot-directory=/boot'
> machine# Usage: grub-install [OPTION] install_device
> 
> Note that GRUB 1 is still pretty important because e.g. EC2 deployments
> require it. So we shouldn't disable the test. It's probably better to
> revert fd5b273
> https://github.com/NixOS/nixpkgs/commit/fd5b273e82cf7e78a94479730cf1f51d3a19c637
> and subsequent changes at this point.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8355#issuecomment-112808741.
