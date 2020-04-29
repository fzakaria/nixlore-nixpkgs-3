From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: do not depend on systemd indirectly
Date: Wed, 29 Apr 2020 13:16:25 +0000
Message-ID: <86208.c621197506@nixpkgs.nixlore.dev>
In-Reply-To: <86208@nixpkgs.nixlore.dev>
References: <86208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86208#issuecomment-621197506
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the `--verbose` flag to rsync.   somewhere at the beginning it poops out those permission isues but I think they're moot.

However after a while progress seems to be stuck:

```
Documentation/arm64/acpi_object_usage.rst
Documentation/arm64/arm-acpi.rst
Documentation/arm64/booting.rst
Documentation/arm64/cpu-feature-registers.rst
Documentation/arm64/elf_hwcaps.rst
Documentation/arm64/hugetlbpage.rst
Documentation/arm64/index.rst
Documentation/arm64/kasan-offsets.sh
Documentation/arm64/legacy_instructions.rst
Documentation/arm64/memory.rst
Documentation/arm64/perf.txt
Documentation/arm64/pointer-authentication.rst
Documentation/arm64/silicon-errata.rst
Documentation/arm64/sve.rst

... here it hangs
```

maybe it's actually the next command after the  `rsync` that is stuck... ill add some more debug logs (`set -x`) to the script
