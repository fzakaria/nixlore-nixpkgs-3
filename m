From: "Robertof" <Robertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Fri, 08 May 2020 21:56:09 +0000
Message-ID: <63720.c626038157@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-626038157
X-GitHub-Login: Robertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone having issues with building images on x86_64, #82718 will certainly help but it's sufficient to just use at least QEMU 5.0 (which came out a few days ago). There were some bugs with memory allocation which were fixed and there are no more errors thrown around for syscalls/memory!

As a shameless plug too, if it helps anyone, I made a [Docker-based SD image builder](https://github.com/Robertof/nixos-docker-sd-image-builder) which can effortlessy produce `.img` files with OpenSSH built-in (using a key of your choice), so you don't even have to attach your RPi to a display. It automatically sets up QEMU too, if building on `x86_64`.
(note though that the default configuration provided in my repo builds images for Pi 3s, but it should be just a matter of updating `sd-card.nix`)
