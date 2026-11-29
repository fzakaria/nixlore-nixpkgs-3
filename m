From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add expandGenerations and extraEntriesPosition options
Date: Sun, 29 Nov 2026 11:01:44 +0000
Message-ID: <594651.rc4731109289@nixpkgs.nixlore.dev>
In-Reply-To: <594651.patch.4ffb4304ee9b@nixpkgs.nixlore.dev>
References: <594651@nixpkgs.nixlore.dev> <594651.patch.4ffb4304ee9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594651#discussion_r4731109289
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129110144.2pYjOtP0xbWC_1o9lrIg8zLiSmitjUJXKl971-9AU7I@z>

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -605,12 +606,15 @@ def install_bootloader() -> None:
>      config_header += config_entry(
>          1, current_system_boot_spec, str(config("distroName")), time, generation
>      )
> +    if config("extraEntriesPosition") == "beforeGenerations":
> +        config_header += str(config("extraEntries"))
>      config_file = config_header + config_file

`lib.types.lines` doesn't guarantee a trailing newline (e.g. `extraEntries = "/Windows\n  protocol: efi";`). If `extraEntries` doesn't end with `\n`, concatenating `config_header + config_file` will glue `/NixOS generations` onto the end of the last line of `extraEntries`, corrupting both entries.

Could we ensure a trailing newline when `extraEntries` is non-empty? For example:

```python
    if config("extraEntriesPosition") == "beforeGenerations":
        extra_entries = str(config("extraEntries"))
        if extra_entries and not extra_entries.endswith("\n"):
            extra_entries += "\n"
        config_header += extra_entries
```
