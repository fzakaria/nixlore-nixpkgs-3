From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-confinement: Fix DynamicUser support
Date: Sun, 07 Jul 2019 16:01:29 +0000
Message-ID: <64405.c509011219@nixpkgs.nixlore.dev>
In-Reply-To: <64405@nixpkgs.nixlore.dev>
References: <64405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64405#issuecomment-509011219
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I'll have a look by what this is caused later. Probably need to
make more things read/write. Setting `systemd-analyze log-level debug` will
print more detailed info about why the mount failed. If you're in the mood
to investigate yourself.

On Sun, Jul 7, 2019, 17:41 gazally <notifications@github.com> wrote:

> I rebased #63863 <https://github.com/NixOS/nixpkgs/pull/63863> on this
> and enabled confinement with mode = "chroot-only". I had to add
> yggdrasil's config file to BindReadOnlyPaths, and then got this error:
>
> Jul 07 08:23:13 sockeye systemd[1]: Starting Yggdrasil Network Service...
> Jul 07 08:23:13 sockeye systemd[8035]: yggdrasil.service: Failed to set up mount namespacing: No such file or directory
> Jul 07 08:23:13 sockeye systemd[8035]: yggdrasil.service: Failed at step NAMESPACE spawning /nix/store/xwbhik24q3f909mhygk7cyr9grnbxmas-unit-script-yggdrasil-pre-start: No such file or directory
> Jul 07 08:23:13 sockeye systemd[1]: yggdrasil.service: Control process exited, code=exited status=226
> Jul 07 08:23:13 sockeye systemd[1]: yggdrasil.service: Failed with result 'exit-code'.
> Jul 07 08:23:13 sockeye systemd[1]: Failed to start Yggdrasil Network Service.
>
> Here's the rebased branch
> <https://github.com/gazally/nixpkgs/tree/yggdrasil-64405> and the only
> configuration needed is service.yggdrasil.enable = true if you want to
> try it out.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/64405?email_source=notifications&email_token=AAEZNI3JJEPJRVSQX3M7NSTP6IFD3A5CNFSM4H6UP55KYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGODZLN4GI#issuecomment-509009433>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAEZNI3CZNM6ZEL2NYISG33P6IFD3ANCNFSM4H6UP55A>
> .
>
