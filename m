From: "lizzha" <lizzha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install NixOS on Hyper-v
Date: Thu, 17 Sep 2015 08:21:22 +0000
Message-ID: <9899.c141001055@nixpkgs.nixlore.dev>
In-Reply-To: <9899@nixpkgs.nixlore.dev>
References: <9899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9899#issuecomment-141001055
X-GitHub-Login: lizzha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Lili,

There're following words in the installation guidance.
Note: Depending on your hardware configuration or type of file system, you may need to set the option boot.initrd.kernelModules to include the kernel modules that are necessary for mounting the root file system, otherwise the installed system will not be able to boot. (If this happens, boot from the CD again, mount the target file system on /mnt, fix /mnt/etc/nixos/configuration.nix and rerun nixos-install.) In most cases, nixos-generate-config will figure out the required modules.

Can you please have a try to include driver hv_vmbus and hv_storvsc in the initrd in this way?
