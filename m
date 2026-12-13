From: "lepinx" <lepinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] linux: disable ACPI_TINY_POWER_BUTTON
Date: Sun, 13 Dec 2026 23:21:30 +0000
Message-ID: <602114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602114
X-GitHub-Login: lepinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213232130.hHKC81SB5p-SSBGfAaUL2pUCtkH2hTJp4ps4vPNXtQY@z>

`ACPI_TINY_POWER_BUTTON` is an alternative to `ACPI_BUTTON`, but Kconfig still
lets both be built as modules, so both match the same ACPI power button and
module load order decides which one wins. When the tiny driver wins, a power
button event seen on s2idle resume powers the machine off (NixOS/nixpkgs#577729).
NixOS handles the power key through `ACPI_BUTTON` and logind.

Resulting config: `# CONFIG_ACPI_TINY_POWER_BUTTON is not set` instead of
`CONFIG_ACPI_TINY_POWER_BUTTON=m`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602114
base-commit: 73b8b5f16f73b557668a740b004f070dca3b3248
