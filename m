From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Wed, 23 Jan 2019 06:29:56 +0000
Message-ID: <53901.rc250068737@nixpkgs.nixlore.dev>
In-Reply-To: <53901.patch.f26280e0222b@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.patch.f26280e0222b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r250068737
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -107,6 +112,74 @@ def write_entry(profile, generation, machine_id):
> [...]
> +            "--add-section", ".osrel={}/etc/os-release".format(generation_dir), "--change-section-vma", ".osrel=0x20000",
> +            "--add-section", ".cmdline={}".format(kernel_param_file),           "--change-section-vma", ".cmdline=0x30000",
> +            "--add-section", ".linux={}/kernel".format(generation_dir),         "--change-section-vma", ".linux=0x40000",
> +            "--add-section", ".initrd={}".format(initrd),                       "--change-section-vma", ".initrd=0x3000000",
> +            "{}/sw/lib/systemd/boot/efi/linuxx64.efi.stub".format(generation_dir),
> +            tmp_path
> +        ])
> +        sign_path(tmp_path, efi_file)

In the error case `efi_file` should be removed too.
I suggest to move the code to move the code that 
creates the new efistub to a dedicated function.
and then add a `try: except:` block that removes everything.

```python
try:
   efi_file = create_efi_stub(...)
   # here comes the code writing SECURE_BOOT_ENTRY
except Exception as e:
   for leftover in [efi_file, entry_tmp, entry_file]:
      try:
          os.remove(leftover)
      except:
          pass
   raise e
```

This should make `write_secureboot_entry` also shorter and easier to reason about.

**Update** After re-reading the code I am no longer sure removing older files is the right thing to do because the entries might come from previous attempts to populate `/boot`. In that case the only file that is safe to remove is `entry_tmp`.
