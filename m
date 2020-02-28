From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: init at unstable-2018-03-15
Date: Fri, 28 Feb 2020 17:28:08 +0000
Message-ID: <81200.c592627304@nixpkgs.nixlore.dev>
In-Reply-To: <81200@nixpkgs.nixlore.dev>
References: <81200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81200#issuecomment-592627304
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I figured it out - some of the tooling didn't like the `_60.00` part of `1280x800_60.00`.

Removing this, I was able to build a working edid file.

I added the package to `hardware.firmware`, and after adding `boot.kernelParams = [ "drm.edid_firmware=edid/1280x800.bin"];`, qemu successfully booted up in the desired resolution :tada:
