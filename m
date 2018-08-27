From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Mon, 27 Aug 2018 09:01:13 +0000
Message-ID: <45345.c416162763@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#issuecomment-416162763
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The installer-child.nix file is mostly a copy of the installer.nix file. This seems a bit wasteful, and will not be able to get value from updates to the installer.nix tests.

> It should be possible to integrate the child configurations tests directly into installer.nix; using the appropriate hooks to add the additional test commands. Though, I must think you already explored the possibility: were there anything stopping you from integrating? What needs to be done to integrate them better?

I agree that including these tests in `installer.nix` would be a better approach.

On my system, test for one configuration takes roughly 45 mins. Most the time in the test is spent in the `nixos-install` step. Due to the turn around time, I opted for a minimal test case rather than integrating the test into `installer.nix`.  I am running nixos in a virtualbox guest on a Windows 10 host. I dont know if this configuration is contributing to the large test runtime.

> Furthermore, I would like to see an additional test for the child configurations using EFI grub; in theory there shouldn't be any differences, but building both tests ensures it will also work on EFI.

I can add this.
