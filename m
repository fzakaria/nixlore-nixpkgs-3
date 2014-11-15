From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various changes and fixes with the general aim to support netbooting NixOS
Date: Sat, 15 Nov 2014 00:58:05 +0000
Message-ID: <2920.c63152286@nixpkgs.nixlore.dev>
In-Reply-To: <2920@nixpkgs.nixlore.dev>
References: <2920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2920#issuecomment-63152286
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About an init in the initrd, you may be interested in my systemd in initrd
branch: https://github.com/lethalman/nixpkgs/commits/systemd

On Sat, Nov 15, 2014 at 1:28 AM, Jan Malakhovski notifications@github.com
wrote:

> @wmertens https://github.com/wmertens @jagajaga
> https://github.com/jagajaga @iElectric https://github.com/iElectric
> a) it doesn't work perfectly; b) it's so ugly I'm embarrassed.
> 
> What I do is I generate a pxelinux and/or iPXE configuration files
> referencing a set of system profiles and nixos expressions for
> dhcp/atftp/lighttp daemons from types.loaOf types.attrs where each
> element contains nixos-config and some PXE settings.
> 
> PXE and nixos daemon configurations are more or less okay, but the main
> part that evaluates nixos-configs into netbootable system profiles is so
> abhorrent I'm seriously surprised that it works. The problem is that
> netbooting with network-mounted root needs an early network, which I
> currently provide by a custom kernel config (with all the networking
> drivers and nfs builtin and "ip=dhcp" parameter), initrd (fs root mounting
> hack similar to live-cd profile) and some minor hacks (like persistent
> dhcpcd). Even after all that this doesn't ensure a successful boot, because
> some network card drivers need firmware blobs which are to be supplied by
> userspace, but "ip=dhcp" forces the kernel to mount/run initrd only after
> the network is up.
> 
> In a way, I'm waiting for someone to make initrd configuration somewhat
> more modular so that one could generate a proper initrd with a service
> which would set the network up before /nix/store is mounted. Starting an
> init daemon from initrd would be perfect, but even a modular initrd/init
> script with an easy way to place packages onto initrd would be nice. I
> tried to implement this in a proper way myself, but after two weeks of
> non-stop hacking it turned out to be much more work than I was prepared to
> commit. Currently, I have a setup that has something like 80% chance of
> working, with 20% of effort (and I'm not happy with that).
> 
> What I can probably do with a clear conscience is to transform the PXE
> part into nixos service, and put everything else into an example
> configuration profile. Will that be okay?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2920#issuecomment-63150490.

## 

www.debian.org - The Universal Operating System
