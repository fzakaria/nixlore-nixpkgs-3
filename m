From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nixos/systemd-boot: boot counting and automatic fallback
Date: Tue, 23 Mar 2021 20:47:11 +0000
Message-ID: <84204.rc599931495@nixpkgs.nixlore.dev>
In-Reply-To: <84204.patch.249b061fed0b@nixpkgs.nixlore.dev>
References: <84204@nixpkgs.nixlore.dev> <84204.patch.249b061fed0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84204#discussion_r599931495
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -16,6 +17,68 @@
> [...]
> +            append_initrd_secrets = profile_path(self.profile, self.generation, "append-initrd-secrets")
> +            subprocess.check_call([append_initrd_secrets, "@efiSysMountPoint@%s" % (initrd)])
> +        except FileNotFoundError:
> +            pass
> +
> +        generation_dir = os.readlink(system_dir(self.profile, self.generation))
> +        tmp_path = self.path + ".tmp"
> +        kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)

As of https://github.com/NixOS/nixpkgs/commit/5276ebb5ee9bdd47e476d507b12141e84d2903d6, `systemConfig` has been removed.

```suggestion
        kernel_params = "init=%s/init " % generation_dir
```
