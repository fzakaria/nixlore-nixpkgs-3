From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Tue, 30 Sep 2014 22:37:30 +0000
Message-ID: <2079.c57394047@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-57394047
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this replace the existing OS? What about the boot records, NixOS 
allows you to change between configuration changes during boot.

On 30/09/2014 11:20 PM, wmertens wrote:

> So in summary, to replace a system with NixOS while retaining the 
> partitioning, these are the minimal steps:
> 1. Be root
> 2. Install Nix as root (|# curl https://nixos.org/nix/install | sh|)
>    and load the profile script.
> 3. Somehow obtain |nixos-generate-config| and |nixos-install| which
>    are in nixos, not nixpkgs
> 4. Init |/nixos|: |# mkdir /nixos && nixos-generate-config --root
>    /nixos|
> 5. Edit the generated NixOS config:
>    1. Tell NixOS that it lives under |/nixos|
>    2. Make sure to include the correct sshd config and networking
> 6. Run |nixos-install|
> 7. Reboot, NixOS should come up
> 
> Right? I'm wondering about having |/nix| twice, once as |/nix| and 
> once as |/nixos/nix|. Perhaps a bind mount?
> 
> Another option would be to tweak the Nix installer so it immediately 
> allows installing into a chroot. So then you'd run a script and you 
> end up in a chrooted NixOS environment, ready to run nixos-rebuild. 
> Probably better? For that the steps would be:
> 1. As root, run |# curl https://nixos.org/nixos/install | sh|
>    /(doesn't exist yet)/
> 2. This creates NixOS chroot:
>    1. Under |/nixos| unless overridden with |NIXOS_ROOTDIR=...|
>    2. Bind mounts |/dev|, |/proc| and |/sys|
>    3. Auto-generates config with subdir-root already set
>    4. Opens chroot'ed shell.
>    5. _Does not_ run |systemd|. Is that a problem?
> 3. Complete installation by tweaking NixOS config, |nixos-rebuild
>    boot| and |reboot|
>    1. This can of course be automated on predictable environments
>       like Digital Ocean, perhaps using environment variables to
>       pass the initial config to the NixOS install script so the
>       entire installation is a single SSH command.
> 
> Makes sense? Am I missing something? Note that |/home| can thus be 
> shared between OSes...
> 
> —
> Reply to this email directly or view it on GitHub 
> https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-57312059.

## 

Founder of Polycademy & SnapSearch
http://polycademy.com
https://snapsearch.io
+61420925975
