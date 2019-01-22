From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Tue, 22 Jan 2019 18:08:01 +0000
Message-ID: <53901.rc249898189@nixpkgs.nixlore.dev>
In-Reply-To: <53901.patch.f26280e0222b@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.patch.f26280e0222b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r249898189
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -107,6 +112,74 @@ def write_entry(profile, generation, machine_id):
> [...]
> +        profile_path(profile, generation, "initrd"),
> +        initrd
> +    )
> +
> +    try:
> +        append_initrd_secrets = profile_path(profile, generation, "append-initrd-secrets")
> +        subprocess.check_call([append_initrd_secrets, "@efiSysMountPoint@%s" % (initrd)])
> +    except FileNotFoundError:

I would prefer an explicity check if the file exists:

```
if os.path.exists(append_initrd_secrets):
    subprocess.check_call([append_initrd_secrets, "@efiSysMountPoint@%s" % (initrd)])
```
