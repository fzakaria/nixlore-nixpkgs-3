From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Thu, 31 Dec 2020 09:54:46 +0000
Message-ID: <74316.c752908423@nixpkgs.nixlore.dev>
In-Reply-To: <74316@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#issuecomment-752908423
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im pretty sure the machines.target is enabled by default...

I agree that Systemd-nspawn@.service should have a wantedBy=machines.target
by default though if that isn't the case. To align it with upstream.

On Wed, 30 Dec 2020, 20:33 Henri Menke, <notifications@github.com> wrote:

> I haven't reviewed this PR in detail but I'm strongly in favor of a
> refactor of systemd.nspawn. Right now it's barely usable. I had to add
> some boilerplate which is nowhere to be found in the documentation to make
> the container boot at all.
>
> {
>
>   # Boilerplate
>
>   systemd.targets.machines.enable = true;
>
>   systemd.services."systemd-nspawn@archlinux" = {
>
>     enable = true;
>
>     wantedBy = [ "machines.target" ];
>
>   };
>
>
>
>   # Actual container
>
>   systemd.nspawn."archlinux" = {
>
>     enable = true; # does this even do anything?
>
>     execConfig = {
>
>       Boot = true;
>
>     };
>
>   };
>
> }
>
> But even with these options, the container still refuses to shut down
> properly on reboot and I'm stuck at the dreaded
>
> [    **] A stop job is running for systemd-n…@archlinux.service (7s / 1min 30s)
>
>
> In the journal it leaves
>
> Dec 30 19:21:48 nixos systemd[1]: Stopping systemd-nspawn@archlinux.service...
>
> Dec 30 19:21:48 nixos systemd-nspawn[499]: archlinux login: Trying to halt container. Send SIGTERM again to trigger immed>
>
> Dec 30 19:21:48 nixos systemd-nspawn[499]: systemd 245.5-2-arch running in system mode. (+PAM +AUDIT -SELINUX -IMA -APPAR>
>
> Dec 30 19:21:48 nixos systemd-nspawn[499]: Detected virtualization systemd-nspawn.
>
> Dec 30 19:21:48 nixos systemd-nspawn[499]: Detected architecture x86-64.
>
> Dec 30 19:23:18 nixos systemd[1]: systemd-nspawn@archlinux.service: State 'stop-sigterm' timed out. Killing.
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/74316#issuecomment-752733731>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI6XEG7JM2R6NNYB6I3SXN6BDANCNFSM4JSEIS6Q>
> .
>
