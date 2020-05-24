From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Request ZFS/LUKS passwords via Plymouth
Date: Sun, 24 May 2020 18:53:28 +0000
Message-ID: <88789.rc429664745@nixpkgs.nixlore.dev>
In-Reply-To: <88789.patch.ef0867ec6503@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev> <88789.patch.ef0867ec6503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789#discussion_r429664745
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -421,8 +421,29 @@ in
> [...]
> +                    for i in $(seq 1 3); do
> +                        if askPassword "Enter key for $encryptionroot: " | zfs load-key "$encryptionroot"; then
> +                            success=1
> +                            break
> +                        fi
> +                    done
> +
> +                    if [ -z "success" ]; then

```suggestion
                    if [ -z "$success" ]; then
```
