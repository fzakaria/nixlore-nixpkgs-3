From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grisbi: preferences are never saved
Date: Fri, 22 Nov 2019 11:05:31 +0000
Message-ID: <73880.c557490704@nixpkgs.nixlore.dev>
In-Reply-To: <73880@nixpkgs.nixlore.dev>
References: <73880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73880#issuecomment-557490704
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, Nix packages try to be self-contained but there are some runtime dependencies that would not be easy to include into the package, or it would be grossly inefficient. In this case grisbi depends on a D-Bus daemon with dconf service registered.

And while it would be possible to wrap grisbi in such a way that it runs its own D-Bus session bus and run dconf instance on it, each program running its own D-Bus server and dconf instance would soon leave you without any free memory. Regular Linux distributions solve this issue by having programs essentially modify D-Bus configuration, even transitively (grisbi would modify system to install dconf, which would modify system to install dbus, and modify its configuration), this is impure and thus impossible in Nix by design.

It would be possible to create a service that would recognize attempted impurities in programs and propagate impurities into their targets (e.g. see that you installed grisbi, which depends on dconf D-Bus service so it would register it in the global D-Bus daemon) but so far, no-one implemented it AFAIK, probably because it would suffer from many of the same issues as impure package managers.

**Edit:** As layus points out, there are some runtime dependencies that depend on exclusive access to hardware (like X server), which could not be made self-contained at all.
