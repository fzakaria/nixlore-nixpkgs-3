From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Tue, 28 Aug 2018 18:46:43 +0000
Message-ID: <45075.c416698330@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-416698330
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've traced this to code in `efivar` which appears to have been changed since the latest release:

https://github.com/rhboot/efivar/blob/36/src/linux-pci.c#L104

[This commit](https://github.com/rhboot/efivar/commit/6b62aa40cfa1feb924609a065098da98c99e925c) seems to avoid reading `firmware_node/uid` for ACPI root nodes. I'll try overriding the `efivar` package and give this a shot.
