From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Wed, 20 Jan 2021 19:36:57 +0000
Message-ID: <53901.c763884203@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-763884203
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke I unfortunately can't commit to having time to finish up this PR.  I should be available to answer any questions about the tests if anyone else would like to finish this up.  I'd also like to add that we'd also need some documentation for this feature.

However, I do have a slightly more recent version of the secure boot tests at: https://github.com/danielfullmer/nixpkgs/tree/secure-boot-wip2
The biggest change is that the logic for adding secure boot certs was moved into `qemu-vm.nix`.  IIRC, `nixos-rebuild build-vm-with-bootloader` should now also be able to pre-enroll the certificate specified under `boot.loader.systemd-boot.signing-certificate`, so you could interactively test secure boot functionality.

I might not be the best to finish up this PR since I personally wasn't planning to use this feature on my machine until we also had working kernel module signing (https://github.com/NixOS/nixpkgs/pull/87426) and had chained integrity checking to the actual generation NixOS boots via dm-verity / fs-verity / IMA, or something similar, for which I don't have any great ideas.
