From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/wrappers: adopt, add more tests
Date: Wed, 23 Dec 2026 13:06:01 +0000
Message-ID: <605470.rc5032903979@nixpkgs.nixlore.dev>
In-Reply-To: <605470.patch.d906aef48f47@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev> <605470.patch.d906aef48f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470#discussion_r5032903979
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223130601.QZeh0A4kqlFXcS01sut3IO0KV3pdlZXtktJrOLeSOR4@z>

> diff --git a/nixos/tests/wrappers.nix b/nixos/tests/wrappers.nix
> @@ -121,6 +123,13 @@ in
> [...]
>        machine.fail(cmd_as_regular('/run/wrappers/bin/capsh_with_chown --has-p=CAP_SYS_ADMIN'))
>  
> +    # see https://github.com/NixOS/nixpkgs/pull/597236
> +    with subtest("wrapper is static pie"):
> +      elf_header = machine.succeed('readelf -h /run/wrappers/bin/suid_root_busybox')
> +      assert "Position-Independent Executable" in elf_header, "suid_root_busybox is not PIE"
> +      program_header = machine.succeed('readelf -l /run/wrappers/bin/suid_root_busybox')
> +      assert "INTERP" not in program_header, "suid_root_busybox is not static"

Just for the future, `t.assertIn` et al. generate proper diffs out of the box for you.
