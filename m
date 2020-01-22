From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Wed, 22 Jan 2020 19:24:25 +0000
Message-ID: <78090.c577344904@nixpkgs.nixlore.dev>
In-Reply-To: <78090@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#issuecomment-577344904
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens:

This is the *installer* image, as described by the path of the file. It shouldn't be included on a running end-user system.

We don't usually provide hardware-specific configurations in the Nixpkgs repo. For this there is [nixos-hardware](https://github.com/NixOS/nixos-hardware) where we probably should begin adding SBCs too.

But you're right that this is some kind of expectations mismatch. The end-user wants to run the raspberry pi system on their sd card, so why can't they include sd-image-raspberrypi4? Well, that's the `installer/` profile.

* * *

In fact, that profile file, I announce, will be removed from 20.03 once 20.03 is branched off.

Noting again: as previously stated, it will be kept in unstable up until the moment mainline Linux runs on the Raspberry Pi 4. Once mainline boots on the Pi 4, the generic aarch64 image will be the image for both the pi 3 and 4.
