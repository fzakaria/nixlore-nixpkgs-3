From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: default boot entry ignored with systemd v245
Date: Fri, 01 May 2020 06:45:52 +0000
Message-ID: <86422.c622272598@nixpkgs.nixlore.dev>
In-Reply-To: <86422@nixpkgs.nixlore.dev>
References: <86422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86422#issuecomment-622272598
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the bootloader seems like a good idea in general.
I would not perform the check the file manually but rather parse the output of `bootctl status` for now. This would result in less updates (only for systemd version upgrades) and is therefore less risky (at the cost of missing some fixes of without a bump). It also saves us from re-implementing things like finding out where $ESP is and what infix needs to got into `${systemd}/lib/systemd/boot/efi/systemd-boot-${EFI_MACHINE_TYPE_NAME}.efi` path
