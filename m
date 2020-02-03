From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.installer: Port installer and ZFS test to python
Date: Mon, 03 Feb 2020 09:59:30 +0000
Message-ID: <78670.rc374011520@nixpkgs.nixlore.dev>
In-Reply-To: <78670.rc374005042@nixpkgs.nixlore.dev>
References: <78670@nixpkgs.nixlore.dev> <78670.rc374005042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78670#discussion_r374011520
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -566,6 +567,42 @@ def screenshot(self, filename: str) -> None:
>              if ret.returncode != 0:
>                  raise Exception("Cannot convert screenshot")
>  
> +    def copy_from_host_via_shell(self, source: str, target: str) -> None:

At first i am using `copy_from_host`, but with the machine configs that follow later in the script, it doesn't work any longer as the VMs do not seem to support this. For that reason i added the shell variant as an addition.
