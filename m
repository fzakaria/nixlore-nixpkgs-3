From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Started udev Wait for Complete Device Initialization (NixOS 17.03)
Date: Wed, 15 Mar 2017 10:08:59 +0000
Message-ID: <23729.c286697117@nixpkgs.nixlore.dev>
In-Reply-To: <23729@nixpkgs.nixlore.dev>
References: <23729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23729#issuecomment-286697117
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those problems could be separate; try to blacklist `mei_wdt` module.

Thanks! It solved only the `udev Wait for Complete Device Initialization` problem (which was the real annoying one). My laptop now boots again in a few seconds but I can see that the ACPI problems are still there when using `journalctl`. I can't claim that they weren't there before upgrading to 17.03 though because the booting is so fast.

What do I risk losing by keeping this kernel module blacklisted? And are these ACPI failures really a concern or should I close this issue now that my real problem is gone?
