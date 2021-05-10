From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi3 Aarch64: Inconsistent uboot binary names
Date: Mon, 10 May 2021 19:02:53 +0000
Message-ID: <55112.c837159488@nixpkgs.nixlore.dev>
In-Reply-To: <55112@nixpkgs.nixlore.dev>
References: <55112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55112#issuecomment-837159488
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this issue. It is maybe not solved, but it is probably not "solvable". Here's why:

The boot process for the Raspberry Pi faimly of SBCs is a bit convoluted, and we have multiple schemes usable in NixOS to deal with it.

The generic SD image's "FIRMWARE" partition has to be seen as an opaque blob, which you shouldn't peek in. So with the up-to-date generic SD images, you **should not** set any `boot.loader.raspberryPi` options. In this instance, you should not care about the name of the u-boot binary.

The `boot.loader.raspberryPi` options are to be used by people who customize a Raspberry Pi image for use with it. It is assumed that their installation has always had been managed by the option, and assuming this, the u-boot filenames will stay coherent.

#112677 may be somewhat related, if only because it touches `boot.loader.raspberryPi`.

Feel free to ask questions if you have any. I know this is not a simple topic.
