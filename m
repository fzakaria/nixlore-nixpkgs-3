From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Fri, 22 Feb 2019 12:05:16 +0000
Message-ID: <45345.rc259315348@nixpkgs.nixlore.dev>
In-Reply-To: <45345.patch.bc68f85326cc@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev> <45345.patch.bc68f85326cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#discussion_r259315348
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -185,6 +194,43 @@ let
> [...]
> +        # Reboot Machine
> +        $machine = createMachine({ ${hdFlags} qemuFlags => "${qemuFlags}", name => "clone-default-config" });
> +        ${preBootCommands}
> +        $machine->waitForUnit("multi-user.target");
> +
> +        # Booted configuration name should be Home
> +	# This is not the name that shows in the grub menu.
> +	# The default configuration is always shown as "Default"

Indentation messed up here
