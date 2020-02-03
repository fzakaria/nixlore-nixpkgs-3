From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.installer: Port installer and ZFS test to python
Date: Mon, 03 Feb 2020 10:05:48 +0000
Message-ID: <78670.rc374014650@nixpkgs.nixlore.dev>
In-Reply-To: <78670.rc374005042@nixpkgs.nixlore.dev>
References: <78670@nixpkgs.nixlore.dev> <78670.rc374005042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78670#discussion_r374014650
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -566,6 +567,42 @@ def screenshot(self, filename: str) -> None:
>              if ret.returncode != 0:
>                  raise Exception("Cannot convert screenshot")
>  
> +    def copy_from_host_via_shell(self, source: str, target: str) -> None:

I assume this is because `/tmp/shared` from `nixos/modules/virtualisation/qemu-vm.nix` isn't setup in the installer.

Can we just invoke the `mount` command manually before running `copy_from_host`?
