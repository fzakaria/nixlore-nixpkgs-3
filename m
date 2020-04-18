From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.luks: remove x86_64/i586 AES modules
Date: Sat, 18 Apr 2020 16:17:22 +0000
Message-ID: <85074.c615897399@nixpkgs.nixlore.dev>
In-Reply-To: <85074@nixpkgs.nixlore.dev>
References: <85074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85074#issuecomment-615897399
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace @Emantor I tested using `build-vm` as suggested, and as far as I can tell it looks good! The `FATAL` warning is gone, the build succeeded, and I was able to run the vm. That doesn't test the drive decryption, but it certainly _sounds_ like that should work.

Again, since I only have access to one machine (and need it for work), I'm hesitant to try it for real (not in a vm, actually rebuild and reboot), but I'm probably being too cautious.

For reference, my test involved:
1. checking out the PR branch,
```sh
git clone git@github.com:Emantor/nixpkgs.git -b fix/boot_kernel_module ./test-nixpkgs
```
2. building against that checkout,
```sh
sudo nixos-rebuild build-vm -I nixpkgs=./test-nixpkgs --max-jobs 1
```
3. running the resulting vm,
```sh
./result/bin/run-nixosbox-vm
```

The full build logs are in this gist: https://gist.github.com/ivanbrennan/e006577dd65d26d6a6f20435e9912f57#file-nixos-build-vm-log

The kernel modules section can also be seen here:
https://gist.github.com/ivanbrennan/e006577dd65d26d6a6f20435e9912f57#file-kernel-modules-log

I noticed a bunch of warnings related to udev rules, like:
```
substituteStream(): WARNING: pattern '"/sbin/modprobe' doesn't match anything in file '/nix/store/0l4g1v3jj653psy5db80qajii7ql40s2-udev-rules/00-path.rules'
```
The relevant section of the build logs can be seen here: https://gist.github.com/ivanbrennan/e006577dd65d26d6a6f20435e9912f57#file-udev-rules-log

I don't think the udev rules warnings are related, nor do they look problematic -- just something I noticed when searching the logs for "fatal", "error", and "warning"
