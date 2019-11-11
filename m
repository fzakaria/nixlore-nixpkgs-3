From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 11 Nov 2019 09:39:15 +0000
Message-ID: <63720.c552366626@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-552366626
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thanks @samueldr and @tkerber for your work on this.

I have a rpi4 running with nixos (building an sd-image based on @tkerber's initial work, from his branch, i did not realize his work got merged at the time). [1]

[1] https://gist.github.com/ardumont/5c40f992dd11d98e51707784365de094

Status: wifi is fine, 4G of ram is used, usb as well (both usb2 and usb3).

My main issue being that it always boots as if it was a fresh sd-card install (`nixos-rebuild switch` after that and back on my feet to my latest generation). I guess it's because the boot files are not updating during the generation switch (I am not sure whether i am at fault or not here).

So, i was trying to enable u-boot since @samueldr seemed done ;)

Trying to make the rpi4 boot with u-boot enabled, i'm stuck on kernel boot.
u-boot starts up fine but then the kernel loading step hangs. But that's expected for now as @samueldr explained [2]

[2] https://github.com/NixOS/nixpkgs/pull/70796#issuecomment-552238845

Again thanks.

Cheers,
