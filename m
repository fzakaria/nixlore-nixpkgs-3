From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] nixos/wrappers: adopt, add more tests
Date: Sat, 26 Dec 2026 19:46:33 +0000
Message-ID: <605470.rc5062482096@nixpkgs.nixlore.dev>
In-Reply-To: <605470.rc5062128951@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev> <605470.rc5062128951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470#discussion_r5062482096
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226194633.dSDpjjKIkoGIUuBRaV4y96l8iOq_5b9ykfNehcWe53w@z>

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

Not sure I understand how this is a blocker for this PR though?
