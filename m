From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Thu, 23 Aug 2018 23:13:50 +0000
Message-ID: <45075.c415602297@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-415602297
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superm1 Boot Order Locking is not not enabled in UEFI settings.

In addition, I've removed all supervisor passwords and disabled firmware-update security requirements, but I still see the same errors.

It appears that some kernel feature is not enabled for fwupdmgr (or its efibootmgr dependency) to get information about the ESP. The `sys/devices/pci0000:00/firmware_node/uid` error in particular makes me suspect this.
