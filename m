From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Tue, 28 Mar 2017 23:31:47 +0000
Message-ID: <24386.c289936584@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-289936584
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the difference between your method and mine is that I'm also de
rypting the keyfile image. That is a single password to unlock the image
and then all subsequent drives pointing to the unlocked device. It used to
work without those errors, and now it has those errors but still works in
the end. That makes me think something changed in the unlocking order.
On 29/03/2017 10:25 AM, "Nick Hu" <notifications@github.com> wrote:

> The way I do this, with an encrypted /boot on the same partition as /, is
> as follows:
>
>   boot.initrd.luks.devices = [{
>     name = "cryptlvm"; device = "/dev/disk/by-uuid/<redacted>";
>     allowDiscards = true;
>     keyFile = "/crypto_keyfile.bin";
>   }];
>   boot.initrd.prepend = ["${/crypto_keyfile.cpio.gz}"];
>
> Works fine on nixos unstable without the errors you're mentioning. You
> could set up secondary encrypted filesystems with crypttab if you wanted
> to.
>
> iirc crypto_keyfile.cpio.gz is created with
>
> cpio -o -H newc <<< "crypto_keyfile.bin" > crypto_keyfile.cpio
> gzip crypto_keyfile.cpio
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-289935501>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAnHHdSgRQNWF2SGlZWKdzfY-SMjEvaXks5rqZb9gaJpZM4MqSCc>
> .
>
