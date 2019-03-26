From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Tue, 26 Mar 2019 16:22:41 +0000
Message-ID: <53901.rc269195207@nixpkgs.nixlore.dev>
In-Reply-To: <53901.patch.f26280e0222b@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.patch.f26280e0222b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r269195207
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -107,6 +110,105 @@ def write_entry(profile, generation, machine_id):
> [...]
> +
> +        # Very likely to move across filesystems, so use
> +        # shutil.move over os.rename.
> +        shutil.move(f"{tmpdir}/signed", f"{output}.tmp")
> +        try:
> +            sbverify(f"{output}.tmp")
> +            os.rename(f"{output}.tmp", output)
> +        except:

```suggestion
        except subprocess.CalledProcessError:
```
