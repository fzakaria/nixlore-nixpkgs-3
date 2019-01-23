From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Wed, 23 Jan 2019 06:01:13 +0000
Message-ID: <53901.rc250064171@nixpkgs.nixlore.dev>
In-Reply-To: <53901.patch.f26280e0222b@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.patch.f26280e0222b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r250064171
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -107,6 +112,74 @@ def write_entry(profile, generation, machine_id):
> [...]
> +            )
> +
> +            subprocess.check_call([append_initrd_secrets, "@efiSysMountPoint@%s" % (initrd)])
> +        else:
> +            initrd = profile_path(profile, generation, "initrd"),
> +
> +        generation_dir = os.readlink(system_dir(profile, generation))
> +        tmp_path = "%s.tmp" % (efi_file)

```suggestion
        tmp_path = "%s/efistub" % (tmpdir)
```
