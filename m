From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemctl kexec always boots /nix/var/nix/profiles/system even if custom profile is selected in nixos-rebuild
Date: Sun, 22 Nov 2020 11:35:38 +0000
Message-ID: <50300.c731734175@nixpkgs.nixlore.dev>
In-Reply-To: <50300@nixpkgs.nixlore.dev>
References: <50300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50300#issuecomment-731734175
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I just did a `nixos-rebuild boot` to a new system configuration, and the `/nix/var/nix/profiles/system` symlink *did* change.

`nixos-rebuild boot` apparently changes that symlink, and then invokes `bin/switch-to-configuration boot`, which will update boot loader entries.

I did skim through `src/systemctl/systemctl.c`, it seems systemd will either use an already `kexec --load`ed kernel, or retrieve what to load from `boot_config_default_entry` before doing the kexec. At least when using `sd-boot`, I'd expect this to work?

I'm somewhat hesitant to just introduce a `kexec --load` into the `bin/switch-to-configuration boot` code - this might not work on some platforms, and might make switching slower, too.

Maybe we could add a script to `/etc/systemd/system-shutdown`:

       Immediately before executing the actual system halt/poweroff/reboot/kexec systemd-shutdown will run all executables in
       /usr/lib/systemd/system-shutdown/ and pass one arguments to them: either "halt", "poweroff", "reboot" or "kexec", depending on the chosen action.
       All executables in this directory are executed in parallel, and execution of the action is not continued before all executables finished.

Such script could `kexec --load` from `/nix/var/nix/profiles/system` in the `kexec` case if nothing is `kexec --load`ed already (which could be both the user running `kexec --load`, or systemd by `boot_config_default_entry`.

Having it that way, it'd be fairly decoupled and could easily be disabled from the NixOS module system.
