From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Sun, 29 Aug 2021 23:24:02 +0000
Message-ID: <73404.c907896590@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-907896590
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused. I'm in `/tmp`, it's write-able, and I'm hitting this?
```
[nixos@nixos:/tmp]$ sudo nixos-install --system /nix/store/6y25ndxn9w2biih9g0yrdk77ald72gdg-nixos-system-sinkor-21.11.20210829.784b978 --root /mnt --no-root-passwd
copying channel...
installing the boot loader...
setting up /etc...
setting up secrets...
/nix/store/58d0sjjy6gdq1ryfgrsqsjym7b83zbhc-sops-install-secrets-0.0.1/bin/sops-install-secrets: Error setting up gpg keyring: Cannot read ssh key '/etc/ssh/ssh_host_rsa_key': open /etc/ssh/ssh_host_rsa_key: no such file or directory
Activation script snippet 'setup-secrets' failed (1)
Copied "/nix/store/9xnv1q1v89bkx4g65dfasknzsxglxpp2-systemd-247.6/lib/systemd/boot/efi/systemd-bootaa64.efi" to "/boot/EFI/systemd/systemd-bootaa64.efi".
Copied "/nix/store/9xnv1q1v89bkx4g65dfasknzsxglxpp2-systemd-247.6/lib/systemd/boot/efi/systemd-bootaa64.efi" to "/boot/EFI/BOOT/BOOTAA64.EFI".
Random seed file /boot/loader/random-seed successfully written (512 bytes).
mktemp: failed to create directory via template ‘/mnt/tmp.kYftcsVwDN/initrd-secrets.XXXXXXXXXX’: No such file or directory
Traceback (most recent call last):
  File "/nix/store/ab23bcyfrk9d82lz8b9gl2ljhm4hv5ki-systemd-boot", line 274, in <module>
    main()
  File "/nix/store/ab23bcyfrk9d82lz8b9gl2ljhm4hv5ki-systemd-boot", line 240, in main
    write_entry(*gen, machine_id)
  File "/nix/store/ab23bcyfrk9d82lz8b9gl2ljhm4hv5ki-systemd-boot", line 103, in write_entry
    subprocess.check_call([append_initrd_secrets, "/boot%s" % (initrd)])
  File "/nix/store/mj50n3hsqrgfxjmywsz4ymhayjfpqlhf-python3-3.9.6/lib/python3.9/subprocess.py", line 373, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/dnhvaarm5h7ckc2x54c6pkifsqasrp4l-append-initrd-secrets/bin/append-initrd-secrets', '/boot/efi/nixos/ml7c0qa9zwshlzv79k56jm3d5lh544g4-initrd-linux-5.13.13-initrd.efi']' returned non-zero exit status 1.

```
