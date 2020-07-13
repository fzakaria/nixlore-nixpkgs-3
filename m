From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Mon, 13 Jul 2020 18:18:07 +0000
Message-ID: <69414.c657714679@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-657714679
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like an excellent plan. I wonder if we should turn it into an
RFC to collect feedback and assess fallout?

On Mon, Jul 13, 2020, 20:10 Maximilian Bosch <notifications@github.com>
wrote:

> I'm very sorry for the long time this issue was stale. Since I had a brief
> discussion with
> @fpletz <https://github.com/fpletz> last weekend I'd like to share the
> results with you to gather even further feedback.
> At the end of this comment I'll post the next steps I've planned on this.
>
> *Note:* as this comment became way longer and more detailed than I
> anticipated, I'm wondering
> if the whole process of replacing the current container implementation
> should go through an RFC.
> Summary
>
>    -
>
>    We'd like to get rid of the containers.* module and the nixos-container
>    package in the
>    long run, however we know that it's very hard to get rid of it, so
>    we'd wait *at least* 3
>    NixOS releases after those proposed changes landed in a stable release.
>
>    The deprecation is from our PoV necessary for the following reasons:
>    -
>
>       nixos-container is mostly a wrapper around
>       machinectl(1)
>       <https://www.freedesktop.org/software/systemd/man/machinectl.html>,
>       when
>       using .nspawn-units for containers, we can use machinectl for most
>       of the tasks
>       -
>
>       nspawn-machines usually expect to get configured using networkd. We
>       work around this
>       by configuring the host-side network interfaces *after* the
>       container has booted in an
>       ExecStartPost= hook. Because of that, containers don't have any
>       uplink at boot-time
>       which can lead to unbootable containers (because of timed-out
>       services) in the worst case.
>       -
>
>    We want to introduce a layer on top of systemd.nspawn (which is a
>    simple module to generate
>    nspawn files) that can create a machine from a NixOS config and
>    optionally configures some basic
>    networking.
>
> Networking
>
>    -
>
>    Automatically assigned addresses:
>    -
>
>       By default, a container should get a local address from 192.168/16
>       (as it is currently
>       the case in upstream systemd).
>       -
>
>       Additionally an IPv6 ULA-prefix for containers should be generated
>       to assign an IPv6 address (or prefix) to a container. This isn't
>       implemented yet in upstream
>       systemd which is why I started writing a patch a while ago (which
>       needs a lot of work though
>       before getting usable).
>       -
>
>       When using this approach, a container can optionally get
>       internet-access using NAT.
>       -
>
>    Static network configuration:
>    -
>
>       Optionally it should be possible to statically declare the
>       container's network configuration
>       to e.g. assign public addresses to a container.
>       -
>
>       We want to keep this pretty thin however and make it rather simple
>       for administrators
>       to customize the network configuration for their containers.
>
> Additional Features
>
>    -
>
>    nixos-container can be replaced by machinectl and a new tool which
>    generates a rootfs
>    and places it into /var/lib/machines using a NixOS configuration for a
>    container.
>    -
>
>    Only mount store-paths into the container that are actually needed
>    (I've written a draft for this,
>    I mostly have to figure out the performance implications of creating
>    lots of bind-mounts).
>    -
>
>    switch-to-configuration should be able to decide whether to restart a
>    container or whether to
>    only activate the new configuration when deploying a host.
>
> Migration
>
> As mentioned above, we'd like to replace the current container feature
> with a very long transition
> period.
>
> I'm not sure yet how a migraiton-path should look in detail, but since
> we're not switchting
> technologies, it should be possible to write down a detailed migration
> recipe (in theory at least).
> Roadmap
>
> Please note though that I'll have a few exams at the end of July and in
> August, so this won't
> make it into 20.09 (I'd target 21.03 for now) to get extensive community
> feedback on this.
>
> I'll try to publish a usable draft until the end of August/September
> including IPv6 support.
> Then we'd have a basic proof-of-concept to work with.
>
> I planned further steps on this in this year's fall.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-657711139>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI2WSTMYXKRDZHVOXZLR3NE3FANCNFSM4I2K5BSQ>
> .
>
