From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] nixos/wrappers: adopt, add more tests
Date: Sat, 26 Dec 2026 20:41:06 +0000
Message-ID: <605470.rc5062700227@nixpkgs.nixlore.dev>
In-Reply-To: <605470.rc5062128951@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev> <605470.rc5062128951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470#discussion_r5062700227
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226204106.f6TBSkuCw-jwmFEwXl-ku6E9w-b5YndGu_bUREP-LZI@z>

> diff --git a/nixos/tests/wrappers.nix b/nixos/tests/wrappers.nix
> @@ -121,6 +123,13 @@ in
> [...]
>        machine.fail(cmd_as_regular('/run/wrappers/bin/capsh_with_chown --has-p=CAP_SYS_ADMIN'))
>  
> +    # see https://github.com/NixOS/nixpkgs/pull/597236
> +    with subtest("wrapper is static pie"):
> +      elf_header = machine.succeed('readelf -h /run/wrappers/bin/suid_root_busybox')
> +      t.assertIn("Position-Independent Executable", elf_header)
> +      program_header = machine.succeed('readelf -l /run/wrappers/bin/suid_root_busybox')
> +      t.assertNotIn("INTERP", program_header)

Mainly due to the merge conflicts. My PR should be simpler I think, and the rebase of this PR on top of mine won't be trivial, and the `nixosTests` of the wrappers above won't be needed IMO.
