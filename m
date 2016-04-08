From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add option to restrict process information to process owners
Date: Fri, 08 Apr 2016 09:55:04 +0000
Message-ID: <14372.c207355266@nixpkgs.nixlore.dev>
In-Reply-To: <14372@nixpkgs.nixlore.dev>
References: <14372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14372#issuecomment-207355266
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added proper handling of `/proc` and `/sys` to `switch-to-configuration.pl` in https://github.com/joachifm/nixpkgs/pull/1. `fileSystems` approach works now on ordinary configurations and in containers but it doesn't work in VMs because of [some overrides](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/qemu-vm.nix#L420). Maybe we want to go with @joachifm's original idea since it works everywhere including tests (and can thus be tested)...
