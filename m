From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support multiple configuration files (selectable from grub)
Date: Sun, 05 Aug 2018 08:09:48 +0000
Message-ID: <23458.c410503656@nixpkgs.nixlore.dev>
In-Reply-To: <23458@nixpkgs.nixlore.dev>
References: <23458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23458#issuecomment-410503656
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Taeradan  Below link has the information on how to switch between `config.nesting.clone` configurations at runtime.

https://nixos.org/nix-dev/2017-June/023967.html

> You can activate the alternative configuration with
>   $ sudo /run/current-system/fine-tune/child-1/bin/switch-to-configuration
> test
> 
>   To revert back either reboot, or
>   $ sudo /run/booted-system/bin/switch-to-configuration test

However the cloned configurations do not show up in the grub menu.  `config.nesting.children` might be the way to go for populating entries in grub but the documentation is sparse.
