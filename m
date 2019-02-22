From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Fri, 22 Feb 2019 12:20:39 +0000
Message-ID: <45345.rc259319454@nixpkgs.nixlore.dev>
In-Reply-To: <45345.patch.bc68f85326cc@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev> <45345.patch.bc68f85326cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#discussion_r259319454
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -317,10 +354,43 @@ in {
> [...]
> +  # one big filesystem partition.
> +  simple = makeInstallerTest "simple" simple-test-config;
> +
> +  # Test cloned configurations with the simple grub configuration
> +  simpleclone = makeInstallerTest "simpleclone" (simple-test-config // clone-test-extraconfig);
> +
> +  # Simple GPT/UEFI configuration using systemd-boot with 3 partitions: ESP, swap & root filesystem
> +  simpleUefiSystemdBoot = makeInstallerTest "simpleUefiSystemdBoot"

Can you also add a test `simpleUefiSystemdBootClone`? Otherwise I don't think systemd-boot + clone is tested
