From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Mon, 03 May 2021 13:45:48 +0000
Message-ID: <85039.c831269699@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-831269699
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied the latest files into my NixOS configuration and it seems to work fine.
One interesting thing I noticed is, that if I set `boot.kernelPackages` to `linuxPackages_latest` from NixOS 20.09, the `i7core_edac` kernel module isn't loaded, `hardware.rasdaemon.extraModules = [ "i7core_edac" ];` doesn't load it and `modprobe i7core_edac` fails with `modprobe: FATAL: Module i7core_edac not found in directory /run/current-system/kernel-modules/lib/modules/5.11.14`. But if I use `linuxPackages_latest` (Linux 5.11.16) from unstable, I don't even need to set `hardware.rasdaemon.extraModules`, the module is loaded automatically. But maybe this is just an issue with my complicated NixOS configuration.
