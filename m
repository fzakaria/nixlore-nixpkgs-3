From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Sun, 20 Dec 2026 15:36:50 +0000
Message-ID: <603760.c7889499673@nixpkgs.nixlore.dev>
In-Reply-To: <603760@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#issuecomment-7889499673
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius Done. I've opted to keep the changes to the tests, but there are also still some tests using `boot.initrd.secrets`, so currently both options are tested at least _somewhere_. If/when this gets merged, I'd open a draft PR that undoes the duplication and leaves `boot.initrd.credentials` as the only implementation (basically similar to what the initial revision did), if that makes sense.

As a side note, while working on this I noticed that the test at `nixosTests.limine.initrdSecrets` is currently logging some errors regarding secrets, but this is also the case on current `master`:

```
vm-test-run-initrdSecrets> machine # [    1.291881] initrd-nixos-copy-secrets-start[70]: find: './proc/69': No such file or directory
vm-test-run-initrdSecrets> machine # [    1.294170] initrd-nixos-copy-secrets-start[70]: find: './proc/72': No such file or directory
vm-test-run-initrdSecrets> machine # [    1.297099] initrd-nixos-copy-secrets-start[70]: find: './proc/74/task/74/net': Invalid argument
vm-test-run-initrdSecrets> machine # [    1.298390] initrd-nixos-copy-secrets-start[70]: find: './proc/74/net': Invalid argument
vm-test-run-initrdSecrets> machine # [    1.299938] systemd[1]: Starting Create System Files and Directories...
vm-test-run-initrdSecrets> machine # [    1.317896] systemd-udevd[79]: Using default interface naming scheme 'v261'.
vm-test-run-initrdSecrets> machine # [    1.326202] initrd-nixos-copy-secrets-start[90]: cp: cannot stat '/.initrd-secrets/./sys/kernel/warn_count': No such file or directory
vm-test-run-initrdSecrets> machine # [    1.328136] systemd[1]: Finished Create System Files and Directories.
vm-test-run-initrdSecrets> machine # [    1.330770] systemd[1]: initrd-nixos-copy-secrets.service: Main process exited, code=exited, status=1/FAILURE
vm-test-run-initrdSecrets> machine # [    1.332494] systemd[1]: initrd-nixos-copy-secrets.service: Failed with result 'exit-code'.
vm-test-run-initrdSecrets> machine # [    1.334920] systemd[1]: Failed to start Copy secrets into place.
```

Since I don't use limine, I'm not sure whether this is a nothingburger, an issue with the test, initrd-secrets, limine the module, or limine the bootloader, but thought I'd drop it here regardless. Either way, the behavior here is unchanged at least.
