From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set LoaderSystemToken EFI variable: Invalid argument
Date: Wed, 11 Dec 2019 05:06:56 +0000
Message-ID: <75457.c564382011@nixpkgs.nixlore.dev>
In-Reply-To: <75457@nixpkgs.nixlore.dev>
References: <75457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75457#issuecomment-564382011
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience, when I run
\`sudo nix-collect-garbage -d\` the deleted generations remain in the bootloader. Running \`nixos-rebuild boot\` cleans them up.

It seems like you're trying to change bootloaders. Hmm...

I once got that same bootctl error when installing NixOS. I worked around it my running the command manually. See if that works.

\-------- Original Message --------
On Dec 11, 2019, 11:17 AM, tbenst < notifications@github.com> wrote:

>
>
>
> No, generations are not changing in grub. Originally I didn’t notice as I use home-manager for most things. I’ve done “nix-collect-garbage -d” and “sudo nix-collect-garbage -d”, yet 53 generations still show in grub. All give a kernel panic as they’ve been deleted now so key files are missing. I do have one generation tagged using -p that can still boot.
>
> My hardware-configuration.nix is nearly identical to another computer that works fine and has /boot specified by label. This seems like an EFI problem per the error above about installing the boot loader
>
> —
> You are receiving this because you commented.
> Reply to this email directly, [view it on GitHub][], or [unsubscribe][].![ADG4LCVJE4WND7MTHXAHARTQYBSUHA5CNFSM4JZEMA72YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEGR2JHI.gif][]

[view it on GitHub]: https://github.com/NixOS/nixpkgs/issues/75457?email_source=notifications&email_token=ADG4LCW5QQVO4FZ4LA2NOUDQYBSUHA5CNFSM4JZEMA72YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEGR2JHI#issuecomment-564372637
[unsubscribe]: https://github.com/notifications/unsubscribe-auth/ADG4LCUIM4DO6QQFTJCZ4STQYBSUHANCNFSM4JZEMA7Q
[ADG4LCVJE4WND7MTHXAHARTQYBSUHA5CNFSM4JZEMA72YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEGR2JHI.gif]: https://github.com/notifications/beacon/ADG4LCVJE4WND7MTHXAHARTQYBSUHA5CNFSM4JZEMA72YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEGR2JHI.gif
