From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Usb modeswitch [WIP]
Date: Thu, 24 Mar 2016 01:19:02 +0000
Message-ID: <14133.c200605214@nixpkgs.nixlore.dev>
In-Reply-To: <14133@nixpkgs.nixlore.dev>
References: <14133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14133#issuecomment-200605214
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there is the option `services.udev.packages` for exactly that. For example, you could create a NixOS module that adds an option in the `hardware` hierarchy to enable usb-modeswitch. This would append the usb-modeswitch package to `services.udev.packages` which would symlink all udev rules from `$out/etc/udev/rules.d` into the actualy path in your NixOS system.

Looks good otherwise. :+1:
